// ── Dithered footage ──
//
// On Critters the renderer footage is dithered like the Milkdrop figure, with
// more tones for its shadows. On Llama it goes through the same Crunch as the
// Milkdrop figure and keeps the blend. Every other look keeps the plain video.

import type { Tone } from '../milkdrop/grade'
import { createGrade } from '../milkdrop/grade'
import { still, whileActive } from './active'
import { colourReader } from './colour'
import { pixelated } from './pixels'

const MAX_DPR = 1.5

export function wireDither(): void {
  for (const film of document.querySelectorAll<HTMLElement>('[data-dither]'))
    mount(film)
}

function mount(film: HTMLElement): void {
  const video = film.querySelector('video')
  if (!video)
    return

  const html = document.documentElement
  const colour = colourReader(film)
  const shown = document.createElement('canvas')
  shown.setAttribute('aria-hidden', 'true')

  // The footage is cropped to the frame here, then the grade reads it.
  const source = document.createElement('canvas')
  const paint = source.getContext('2d', { alpha: false })

  let grade: ReturnType<typeof createGrade> = null
  let started = false
  let lost = false
  let poster: HTMLImageElement | null = null
  let tone: Tone | null = null
  let scale = 1
  let frame = 0
  let drawn = -1

  const sight = whileActive(film, update, '200px 0px')
  const wanted = (): boolean => (html.dataset.look === 'critters' || pixelated()) && !lost

  function readTone(): Tone {
    // Brightness alone. The section's blend gives it the look's colour, and
    // its inversion turns it over on a light page.
    if (pixelated()) {
      return {
        palette: false,
        finish: 'crunch',
        accent: [1, 1, 1],
        highlight: [1, 1, 1],
        ground: [0, 0, 0],
        ink: [1, 1, 1],
        paper: false,
      }
    }

    const light = html.classList.contains('light')
    const accent = colour('var(--look)')
    const ink = colour('var(--look-ink)')

    return {
      palette: false,
      finish: 'halftone',
      accent,
      highlight: ink,
      // The section's own ground, so the frame has no edge against it.
      ground: colour('var(--stage-surface)'),
      ink: light ? ink : accent,
      paper: light,
    }
  }

  // The context waits until a look that needs it is picked, so no other pays.
  function start(): void {
    started = true
    grade = createGrade(shown)
    if (!grade) {
      lost = true
      return
    }

    film.append(shown)
    resize()
    shown.addEventListener('webglcontextlost', () => {
      lost = true
      shown.remove()
      update()
    })
  }

  function resize(): void {
    const width = film.clientWidth
    const height = film.clientHeight
    if (!width || !height)
      return

    scale = Math.min(devicePixelRatio || 1, MAX_DPR)
    source.width = Math.round(width * scale)
    source.height = Math.round(height * scale)
    drawn = -1
  }

  function draw(): boolean {
    if (!grade || !tone || !paint)
      return false

    if (!source.width || !source.height)
      return false

    // Until the video has a frame, and always with reduced motion, the poster
    // is what's showing.
    const live = video!.readyState >= HTMLMediaElement.HAVE_CURRENT_DATA
    const from = live ? video! : poster
    if (!from)
      return false

    const w = live ? video!.videoWidth : poster!.naturalWidth
    const h = live ? video!.videoHeight : poster!.naturalHeight
    if (!w || !h)
      return false

    // object-fit: cover, by hand.
    const fit = Math.max(source.width / w, source.height / h)
    paint.drawImage(from, (source.width - w * fit) / 2, (source.height - h * fit) / 2, w * fit, h * fit)
    grade.draw(source, tone, scale)
    drawn = live ? video!.currentTime : -1

    return true
  }

  function tick(): void {
    frame = requestAnimationFrame(tick)
    if (video!.currentTime !== drawn)
      draw()
  }

  function loadPoster(): void {
    if (poster || !video!.poster)
      return

    const image = new Image()
    image.src = video!.poster
    image.decode().then(() => {
      poster = image
      update()
    }).catch(() => {})
  }

  // Draws at once as well as starting the loop, so the wipe's snapshot of the
  // new look already has the dither in it.
  function update(): void {
    if (wanted() && !started && sight.active)
      start()

    if (!wanted() || !grade) {
      film.classList.remove('dithered')
      cancelAnimationFrame(frame)
      frame = 0
      return
    }

    tone = readTone()
    loadPoster()

    if (draw())
      film.classList.add('dithered')

    const moving = sight.active && !still.matches && !video!.paused
    if (moving && !frame) {
      frame = requestAnimationFrame(tick)
    }
    else if (!moving) {
      cancelAnimationFrame(frame)
      frame = 0
    }
  }

  new ResizeObserver(() => {
    if (!started)
      return

    resize()
    update()
  }).observe(film)

  for (const event of ['play', 'pause', 'loadeddata', 'seeked'])
    video.addEventListener(event, update)

  document.addEventListener('rox:appearance', update)
  still.addEventListener('change', update)
}
