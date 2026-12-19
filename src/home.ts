// The home page's demonstrations. Bundled by scripts/build-enhance.ts to
// static/js/home.js and loaded by that page alone. The markup is complete
// without it: every drawing here starts from what the server rendered.

import { wireCollection } from './home/collection'
import { wireDepth } from './home/depth'
import { wireGlass } from './home/glass'
import { wireHeadline } from './home/headline'
import { wireHero } from './home/hero'
import { wireJackets } from './home/jackets'
import { wireMilkdrop } from './home/milkdrop'
import { wireRadio } from './home/radio'
import { wireRidges } from './home/ridges'
import { wireSound } from './home/sound'
import { wireTabs } from './home/tabs'
import { wireTwoLines } from './home/twolines'
import { HEIGHT, layout, STILL, WIDTH } from './lib/docks'

const root = document.documentElement

const ICON_X = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8 3 4 7l4 4"/><path d="M4 7h16"/><path d="m16 21 4-4-4-4"/><path d="M20 17H4"/></svg>'
const ICON_Y = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m21 16-4 4-4-4"/><path d="M17 20V4"/><path d="m3 8 4-4 4 4"/><path d="M7 4v16"/></svg>'

// ── The player that comes apart ──

function wireStage(): void {
  const stage = document.querySelector<HTMLElement>('[data-stage]')
  const shot = stage?.querySelector<HTMLImageElement>('[data-stage-shot]')
  const parts = stage?.querySelector<HTMLElement>('[data-stage-parts]')
  const edit = document.querySelector<HTMLButtonElement>('[data-stage-edit]')
  const reset = document.querySelector<HTMLButtonElement>('[data-stage-reset]')
  if (!stage || !shot || !parts || !edit || !reset)
    return

  const alts: Record<string, string> = JSON.parse(stage.dataset.alts ?? '{}')
  const editLabel = edit.querySelector('span')!
  const idleText = editLabel.textContent ?? ''
  const doneText = edit.dataset.done ?? idleText

  // Each workspace remembers its own arrangement while the page is open.
  const swaps: Record<string, string[]> = {}
  const canvases = new Map<string, HTMLCanvasElement>()
  const handles = new Map<string, HTMLButtonElement>()

  let look = ''
  let light = false
  let source: HTMLImageElement = shot
  let pinned = false
  let hovering = false

  const wanted = (): { look: string, light: boolean } => ({
    look: root.dataset.look || 'default',
    light: root.classList.contains('light'),
  })

  // The capture at twice the size, for a frame drawn wider than the capture
  // in device pixels. The inline script in Opening.svelte asks for the same
  // file first, so this has to agree with it.
  const sharp = new Set((shot.dataset.sharp ?? '').split(' '))
  const url = (id: string, isLight: boolean): string => {
    const width = sharp.has(id) && shot.clientWidth * devicePixelRatio > WIDTH ? WIDTH * 2 : WIDTH

    return `${shot.dataset.shots}${id}-${isLight ? 'light' : 'dark'}-${width}.webp`
  }

  function paint(): void {
    // Cuts are measured on the 1416 capture. The larger one is that times two.
    const density = Math.max(1, Math.round(source.naturalWidth / WIDTH))

    for (const [key, canvas] of canvases) {
      const ctx = canvas.getContext('2d')
      if (!ctx)
        continue

      // A tile holds as many pixels as its piece of the capture, so a change
      // between the two capture sizes resizes it.
      const [x, y] = key.split(':').map(Number)
      const width = Number(canvas.dataset.w) * density
      const height = Number(canvas.dataset.h) * density
      if (canvas.width !== width || canvas.height !== height) {
        canvas.width = width
        canvas.height = height
      }

      ctx.drawImage(source, x * density, y * density, width, height, 0, 0, width, height)

      // Default's seek strip starts on a row of the panel above it. One
      // repainted line gives the strip a clean top edge once it moves.
      if (look === 'default' && y === 595) {
        ctx.fillStyle = light ? '#b3b3b3' : '#333'
        ctx.fillRect(0, 0, width, density)
      }
    }
  }

  // Positions every canvas and handle for the current arrangement. Elements
  // are kept between calls, so a swap animates from where a panel was.
  function arrange(): void {
    const current = swaps[look] ?? []
    const { panels, handles: wantedHandles } = layout(look, current)
    const seen = new Set<string>()

    for (const panel of panels) {
      const key = `${panel.x}:${panel.y}`
      seen.add(key)

      let canvas = canvases.get(key)
      if (!canvas) {
        // Native-size tiles. Scaling one image under several clips samples
        // across the seams at fractional sizes and leaves hairlines.
        canvas = document.createElement('canvas')
        canvas.dataset.w = String(panel.w)
        canvas.dataset.h = String(panel.h)
        canvas.setAttribute('aria-hidden', 'true')
        canvas.style.width = `${panel.w / WIDTH * 100}%`
        canvas.style.height = `${panel.h / HEIGHT * 100}%`
        canvases.set(key, canvas)
        parts!.append(canvas)
      }

      canvas.style.left = `${panel.left / WIDTH * 100}%`
      canvas.style.top = `${panel.top / HEIGHT * 100}%`
      // Small, even gaps leave room for the swap controls in editing mode.
      canvas.style.setProperty('--dx', `${(panel.left + panel.w / 2 - WIDTH / 2) / WIDTH * 5}cqw`)
      canvas.style.setProperty('--dy', `${(panel.top + panel.h / 2 - HEIGHT / 2) / HEIGHT * 4}cqw`)
    }

    for (const [key, canvas] of canvases) {
      if (!seen.has(key)) {
        canvas.remove()
        canvases.delete(key)
      }
    }

    const live = new Set<string>()
    for (const handle of wantedHandles) {
      live.add(handle.swap)

      let button = handles.get(handle.swap)
      if (!button) {
        button = document.createElement('button')
        button.type = 'button'
        button.innerHTML = handle.horizontal ? ICON_X : ICON_Y
        const name = (handle.horizontal ? stage!.dataset.swapX : stage!.dataset.swapY) ?? ''
        button.setAttribute('aria-label', name)
        button.title = name
        button.addEventListener('click', () => {
          const list = swaps[look] ?? []
          swaps[look] = list.includes(handle.swap) ? list.filter(s => s !== handle.swap) : [...list, handle.swap]
          arrange()
        })
        handles.set(handle.swap, button)
        parts!.append(button)
      }

      button.style.left = `${handle.left / WIDTH * 100}%`
      button.style.top = `${handle.top / HEIGHT * 100}%`
      button.setAttribute('aria-pressed', String(current.includes(handle.swap)))
    }

    for (const [swap, button] of handles) {
      if (!live.has(swap)) {
        button.remove()
        handles.delete(swap)
      }
    }

    stage!.classList.toggle('original', current.length === 0)
    reset!.hidden = current.length === 0
    editing()
  }

  function editing(): void {
    const on = pinned || hovering
    stage!.classList.toggle('active', on)
    parts!.classList.toggle('editing', on)
    for (const button of handles.values())
      button.hidden = !on
  }

  // Cuts the decoded capture into canvases and hides the plain image.
  function show(image: HTMLImageElement, next: { look: string, light: boolean }): void {
    // A player that stays whole is the plain image, cropped by Opening's CSS.
    // Its controls are hidden there too. Other workspaces keep their
    // arrangements for when the reader comes back.
    if (STILL[next.look]) {
      for (const el of [...canvases.values(), ...handles.values()])
        el.remove()
      canvases.clear()
      handles.clear()

      look = next.look
      light = next.light
      shot!.src = image.src
      shot!.alt = alts[look] ?? shot!.alt
      parts!.hidden = true
      stage!.classList.remove('cut')
      pin(false)
      return
    }

    if (next.look !== look) {
      for (const el of [...canvases.values(), ...handles.values()])
        el.remove()
      canvases.clear()
      handles.clear()
    }

    source = image
    shot!.src = image.src
    look = next.look
    light = next.light
    arrange()
    paint()

    shot!.alt = alts[look] ?? shot!.alt
    parts!.hidden = false
    stage!.classList.add('cut')
  }

  // The old panels stay up until the new capture has decoded, so a change of
  // workspace never passes through an empty frame.
  let request = 0
  function load(): void {
    // Returning to the current shot must also cancel a pending switch.
    const ticket = ++request
    const next = wanted()
    if (next.look === look && next.light === light)
      return

    const image = new Image()
    image.decoding = 'async'
    image.src = url(next.look, next.light)
    image.decode().then(() => {
      if (ticket === request)
        show(image, next)
    }).catch(() => {
      // A capture that won't load leaves the last workspace on screen.
    })
  }

  // Keep the original hover target while the picture shrinks inside it.
  // Otherwise the player can move out from under a stationary pointer.
  const target = root.dataset.hero ? stage : stage.parentElement!
  stage.addEventListener('pointermove', (event) => {
    if (hovering || event.pointerType !== 'mouse')
      return

    hovering = true
    editing()
  })
  for (const type of ['pointerleave', 'pointercancel']) {
    target.addEventListener(type, () => {
      hovering = false
      editing()
    })
  }

  function pin(value: boolean): void {
    pinned = value
    edit!.setAttribute('aria-pressed', String(pinned))
    editLabel.textContent = pinned ? doneText : idleText
    editing()
  }

  // Touch readers can tap the artwork itself as well as the edit button.
  // A tap on a swap handle must never toggle the surrounding stage.
  stage.addEventListener('click', (event) => {
    if (root.dataset.hero || hovering || (event.target as Element).closest('button'))
      return
    pin(!pinned)
  })

  edit.addEventListener('click', (event) => {
    pin(!pinned)

    // A keyboard press has no pointer detail. Focus goes to the first handle
    // so the next Tab isn't a hunt for it.
    if (pinned && event.detail === 0)
      parts.querySelector('button')?.focus()
  })

  stage.parentElement!.addEventListener('keydown', (event) => {
    if (event.key !== 'Escape' || !pinned)
      return

    hovering = false
    pin(false)
    edit.focus()
  })

  reset.addEventListener('click', () => {
    swaps[look] = []
    arrange()
    edit.focus()
  })

  document.addEventListener('rox:appearance', load)
  load()
}

// ── Footage ──

// Plays a muted loop while it's on screen and stops it once it leaves. With
// reduced motion the poster stays up.
function wireFootage(): void {
  const videos = [...document.querySelectorAll<HTMLVideoElement>('video[data-play-in-view]')]
  if (!videos.length || matchMedia('(prefers-reduced-motion: reduce)').matches)
    return

  const visible = new Set<HTMLVideoElement>()

  // A hidden tab still intersects, so its loop would download and play unseen.
  const shown = (video: HTMLVideoElement): boolean => !video.closest('.tab-pane:not(.current)')

  const play = (video: HTMLVideoElement): void => {
    if (!shown(video))
      return

    // Autoplay can be refused. The next visibility change or tap tries again.
    video.play().catch(() => {})
  }

  const panes = new Set(videos.map(video => video.closest<HTMLElement>('.tab-pane')).filter(pane => pane !== null))
  for (const pane of panes) {
    pane.addEventListener('rox:tab', (event) => {
      const on = (event as CustomEvent<{ on: boolean }>).detail.on

      for (const video of pane.querySelectorAll<HTMLVideoElement>('video[data-play-in-view]')) {
        if (on && visible.has(video))
          play(video)
        else
          video.pause()
      }
    })
  }

  const watcher = new IntersectionObserver((entries) => {
    for (const entry of entries) {
      const video = entry.target as HTMLVideoElement
      if (entry.isIntersecting) {
        visible.add(video)
        play(video)
      }
      else {
        visible.delete(video)
        video.pause()
      }
    }
  }, { rootMargin: '200px 0px' })

  for (const video of videos)
    watcher.observe(video)

  const resume = (): void => {
    if (document.hidden)
      return
    for (const video of visible) {
      if (video.paused)
        play(video)
    }
  }
  document.addEventListener('visibilitychange', resume)
  window.addEventListener('pointerdown', resume)
}

wireHeadline()
wireRidges()
wireHero()
wireStage()
wireCollection()
wireTabs()
wireSound()
wireFootage()
wireDepth()
wireGlass()
wireMilkdrop()
wireRadio()
wireTwoLines()
wireJackets()
