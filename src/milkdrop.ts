// The Milkdrop tab's live figure: Butterchurn runs a preset, fed by a song
// that exists only as numbers, and the grade pass paints it for the look the
// page is wearing. Bundled on its own to static/js/milkdrop.js, which
// src/home/milkdrop.ts fetches when the tab is about to open and starts and
// stops from there.
//
// Butterchurn gets no AudioContext. Its analysers are only built when it's
// handed one, and every frame's waveform comes in through render().

import type { Rgb } from './home/colour'
import type { Tone } from './milkdrop/grade'
import type { Preset } from './milkdrop/looks'
import bundled from 'butterchurn'
import { pixel } from './home/colour'
import { createGrade } from './milkdrop/grade'
import { LOOKS, ROTATION, start } from './milkdrop/looks'
import { createSignal } from './milkdrop/signal'

// The engine's own resolution. The frame scales it up, and a Milkdrop frame is
// soft enough that the extra pixels past this aren't worth their cost.
const MAX_WIDTH = 960
const MAX_DPR = 1.5

// How long the preset name stays up after a change, as in rox.
const NAME_SECONDS = 4

const BLEND_SECONDS = 1.6

// How long a preset plays before the next one takes over. Counted in played
// time, so it holds while the figure is paused.
const AUTO_SECONDS = 10

const WARM_FRAMES = 45

// Butterchurn's webpack build marks its exports as an ES module only once it
// runs, after esbuild has decided how to import it, so the class can arrive
// one level down.
const butterchurn = 'createVisualizer' in bundled ? bundled : (bundled as unknown as { default: typeof bundled }).default

export interface Engine {
  run: (on: boolean) => void
}

function colourReader(root: HTMLElement): (css: string) => Rgb {
  const probe = document.createElement('span')
  probe.hidden = true
  root.append(probe)

  const paint = document.createElement('canvas').getContext('2d', { willReadFrequently: true })

  // The probe resolves custom properties and color-mix, and a canvas turns
  // whatever colour syntax that comes back as into bytes.
  return (css: string): Rgb => {
    probe.style.color = ''
    probe.style.color = css
    if (!paint)
      return [1, 1, 1]

    paint.fillStyle = '#000'
    return pixel(paint, getComputedStyle(probe).color)
  }
}

function mount(root: HTMLElement): Engine | null {
  const view = root.querySelector<HTMLElement>('[data-milkdrop-view]')
  const label = root.querySelector<HTMLElement>('[data-milkdrop-name]')
  const random = root.querySelector<HTMLButtonElement>('[data-milkdrop-random]')
  const dots = root.querySelector<HTMLElement>('[data-milkdrop-dots]')
  const base = root.dataset.presets
  if (!view || !label || !random || !dots || !base)
    return null

  // Butterchurn draws into a canvas that never joins the page. The grade reads
  // it each frame and draws the one that does.
  const source = document.createElement('canvas')
  const shown = document.createElement('canvas')
  shown.setAttribute('aria-hidden', 'true')

  let visualizer: ReturnType<typeof butterchurn.createVisualizer>
  // Without WebGL 2 the constructor throws, which leaves the still up.
  try {
    visualizer = butterchurn.createVisualizer(null, source, { width: 320, height: 180, pixelRatio: 1, textureRatio: 1 })
  }
  catch (error) {
    console.warn('milkdrop:', error)
    return null
  }

  const grade = createGrade(shown)
  if (!grade)
    return null

  view.append(shown)

  const html = document.documentElement
  const colour = colourReader(root)
  const signal = createSignal()
  const cache = new Map<string, Promise<object>>()

  let look = ''
  let tone: Tone | null = null
  const list = ROTATION
  let index = 0
  // Clicking the dot that's playing holds it. Random shuffles the rotation and
  // a dot puts it back in order, and either one starts it up again.
  let held = false
  let shuffle = false
  let upcoming = 0
  let left = AUTO_SECONDS
  let current: HTMLElement | null = null
  let loaded = ''
  let request = 0

  let on = false
  let lost = false
  let frame = 0
  let last = 0
  let song = 0
  let scale = 1
  let lit = false
  let nameTimer = 0

  function fetchPreset(preset: Preset): Promise<object> {
    let pending = cache.get(preset.file)
    if (!pending) {
      pending = fetch(`${base}${preset.file}.json`).then((response) => {
        if (!response.ok)
          throw new Error(`${response.status} ${preset.file}`)

        return response.json() as Promise<object>
      })
      pending.catch(() => cache.delete(preset.file))
      cache.set(preset.file, pending)
    }

    return pending
  }

  function name(text: string): void {
    label!.textContent = text
    label!.classList.add('shown')
    clearTimeout(nameTimer)
    nameTimer = window.setTimeout(() => label!.classList.remove('shown'), NAME_SECONDS * 1000)
  }

  // Loads the preset at `index` once its file is in. A later call wins, so a
  // quick run of clicks settles on the last one.
  async function show(blend: number): Promise<void> {
    const preset = list[index]
    const ticket = ++request

    try {
      const data = await fetchPreset(preset)
      if (ticket !== request || loaded === preset.file)
        return

      const first = !loaded
      visualizer.loadPreset(data, blend)
      loaded = preset.file

      // A preset starts on a black frame and takes a second or two to fill
      // it. The first one runs that time ahead, unseen, so the tab opens on
      // a picture.
      if (first) {
        for (let i = 0; i < WARM_FRAMES; i++) {
          song += 1 / 30
          visualizer.render({ audioLevels: signal.write(song), elapsedTime: 1 / 30 })
        }
      }
      name(preset.name)

      // The next one is likely wanted soon, and it's a few kilobytes.
      fetchPreset(list[upcoming]).catch(() => {})
    }
    catch (error) {
      console.warn('milkdrop:', error)
    }
  }

  // One dot per preset, in the appearance bar's order of looks.
  function layDots(): void {
    dots!.replaceChildren(...list.map((preset, at) => {
      const dot = document.createElement('button')
      dot.type = 'button'
      dot.title = preset.name
      dot.setAttribute('aria-label', preset.name)
      dot.addEventListener('click', () => {
        if (at === index) {
          hold(!held)
          return
        }

        shuffle = false
        hold(false)
        pick(at)
      })

      return dot
    }))
  }

  function mark(): void {
    current?.style.removeProperty('--progress')
    current = dots!.children[index] as HTMLElement | undefined ?? null

    Array.from(dots!.children).forEach((dot, at) => {
      if (at === index)
        dot.setAttribute('aria-current', 'true')
      else
        dot.removeAttribute('aria-current')
    })
  }

  // Any preset but the one at `at`.
  function other(at: number): number {
    return (at + 1 + Math.floor(Math.random() * (list.length - 1))) % list.length
  }

  function hold(on: boolean): void {
    held = on
    dots!.classList.toggle('auto', !held)
  }

  function pick(at: number, blend = BLEND_SECONDS): void {
    index = at
    upcoming = shuffle ? other(at) : (at + 1) % list.length
    left = AUTO_SECONDS
    mark()
    show(blend)
  }

  // Runs the countdown on the current dot and moves on when it's out. The
  // clock only starts once the picked preset is actually on screen.
  function countdown(dt: number): void {
    if (held || loaded !== list[index].file)
      return

    left -= dt
    if (left <= 0) {
      pick(upcoming)
      return
    }

    current?.style.setProperty('--progress', (1 - left / AUTO_SECONDS).toFixed(3))
  }

  function readTone(): Tone {
    const light = html.classList.contains('light')
    const treatment = LOOKS[look] ?? LOOKS.default
    const accent = colour('var(--look)')
    const ink = colour('var(--look-ink)')

    return {
      palette: treatment.palette,
      finish: treatment.finish,
      accent,
      highlight: treatment.highlight ? colour(treatment.highlight) : ink,
      ground: colour('var(--bg-tint)'),
      // Critters draws in its light grey on dark and its near-black on light.
      ink: light ? ink : accent,
      paper: light,
    }
  }

  // A change of look swaps the colours at once and blends to the look's own
  // preset, so the old picture never comes back in the new colours.
  function follow(): void {
    const wanted = html.dataset.look || 'default'
    if (wanted !== look) {
      look = wanted
      hold(false)
      pick(start(look), loaded ? BLEND_SECONDS : 0)
    }

    tone = readTone()

    if (!frame && lit)
      draw()
  }

  function resize(): void {
    const box = view!.getBoundingClientRect()
    if (box.width < 2 || box.height < 2)
      return

    const dpr = Math.min(window.devicePixelRatio || 1, MAX_DPR)
    const width = Math.min(Math.round(box.width * dpr), MAX_WIDTH)
    const height = Math.round(width * box.height / box.width)
    scale = width / box.width
    if (width === source.width && height === source.height)
      return

    source.width = width
    source.height = height
    visualizer.setRendererSize(width, height)
  }

  function draw(): void {
    if (!tone)
      return

    grade!.draw(source, tone, scale)
    if (!lit) {
      lit = true
      shown.classList.add('lit')
      root.classList.add('running')
    }
  }

  function tick(now: number): void {
    frame = 0
    const dt = Math.min((now - (last || now)) / 1000, 0.1)
    last = now
    song += dt

    if (loaded) {
      visualizer.render({ audioLevels: signal.write(song), elapsedTime: dt || 1 / 60 })
      draw()
      countdown(dt)
    }

    if (on)
      frame = requestAnimationFrame(tick)
  }

  random.addEventListener('click', () => {
    shuffle = true
    hold(false)
    pick(other(index))
  })

  document.addEventListener('rox:appearance', follow)
  new ResizeObserver(resize).observe(view)

  shown.addEventListener('webglcontextlost', () => {
    lost = true
    on = false
    cancelAnimationFrame(frame)
    frame = 0
    shown.remove()
    root.classList.remove('running')
    root.classList.add('fallback')
  })

  resize()
  layDots()
  dots.classList.add('auto')
  follow()

  return {
    run(want: boolean): void {
      // The canvas is gone with its context, and the still has taken over.
      if (lost)
        return

      on = want
      if (on && !frame) {
        last = 0
        frame = requestAnimationFrame(tick)
      }
      else if (!on && frame) {
        cancelAnimationFrame(frame)
        frame = 0
      }
    },
  }
}

;(window as unknown as { roxMilkdrop: typeof mount }).roxMilkdrop = mount
