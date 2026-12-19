// The home page's demonstrations. Bundled by scripts/build-enhance.ts to
// static/js/home.js and loaded by that page alone. The markup is complete
// without it: every drawing here starts from what the server rendered.

import type { Panel } from './lib/docks'
import { wireCollection } from './home/collection'
import { wireDepth } from './home/depth'
import { wireGlass } from './home/glass'
import { wireHeadline } from './home/headline'
import { wireJackets } from './home/jackets'
import { wireMilkdrop } from './home/milkdrop'
import { wireRadio } from './home/radio'
import { wireRidges } from './home/ridges'
import { wireSound } from './home/sound'
import { wireTabs } from './home/tabs'
import { wireTwoLines } from './home/twolines'
import { EVERGREEN_SIDEBAR, HEIGHT, layout, STILL, WIDTH } from './lib/docks'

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

  // Each workspace remembers its own arrangement while the page is open.
  const swaps: Record<string, string[]> = {}
  const canvases = new Map<string, HTMLCanvasElement>()
  const handles = new Map<string, HTMLButtonElement>()

  let look = ''
  let light = false
  let source: HTMLImageElement = shot
  let editing = false
  let offered = false

  const wanted = (): { look: string, light: boolean } => ({
    look: root.dataset.look || 'default',
    light: root.classList.contains('light'),
  })

  // The capture at twice the size, for a frame drawn wider than the capture
  // in device pixels. The inline script in Opening.svelte asks for the same
  // file first, so this has to agree with it.
  const sharp = new Set((shot.dataset.sharp ?? '').split(' '))
  const url = (id: string, isLight: boolean): string => {
    const width = sharp.has(id) && stage.clientWidth * devicePixelRatio > WIDTH ? WIDTH * 2 : WIDTH

    return `${shot.dataset.shots}${id}-${isLight ? 'light' : 'dark'}-${width}.webp`
  }

  function paint(canvas: HTMLCanvasElement, panel: Panel): void {
    const ctx = canvas.getContext('2d')
    if (!ctx)
      return

    // Cuts are measured on the 1416 capture. The larger one is that times two.
    const density = Math.max(1, Math.round(source.naturalWidth / WIDTH))
    const { x, y } = panel
    const width = panel.w * density
    const height = panel.h * density
    if (canvas.width !== width || canvas.height !== height) {
      canvas.width = width
      canvas.height = height
    }
    ctx.drawImage(source, x * density, y * density, width, height, 0, 0, width, height)

    // Default's downsampled dividers pick up neighbouring artwork. Keep the
    // last column of Art and the first row of the seek strip neutral.
    if (look === 'default') {
      ctx.fillStyle = light ? '#b3b3b3' : '#333'
      if (x === 0 && y === 71)
        ctx.fillRect(width - 1, 0, 1, height)
      if (y === 595)
        ctx.fillRect(0, 0, width, density)
    }

    if (look !== 'evergreen')
      return

    const sidebar = EVERGREEN_SIDEBAR
    // The captured window frame would move into the middle after a swap.
    // Extend the adjacent gutter colour over it on each movable side.
    if (x === 0 && y === sidebar.top)
      ctx.drawImage(source, 3 * density, y * density, density, height, 0, 0, density, height)
    if (x !== sidebar.x)
      return

    // Evergreen's two right panels share a rounded background in the capture.
    // When reversed, trade their empty edge strips too, so the rounded ends
    // stay on the outside and the two straight edges meet in the middle.
    if (panel.top !== y) {
      const edge = 12 * density
      const top = (y === sidebar.top ? sidebar.queue : sidebar.top) * density
      const bottom = (y === sidebar.top ? sidebar.bottom : sidebar.queue) * density
      ctx.drawImage(source, x * density, top, width, edge, 0, 0, width, edge)
      ctx.drawImage(source, x * density, bottom - edge, width, edge, 0, height - edge, width, edge)
    }
    ctx.drawImage(source, (WIDTH - 3) * density, y * density, density, height, width - density, 0, density, height)
  }

  // Positions every canvas and handle for the current arrangement. Elements
  // are kept between calls, so a swap animates from where a panel was.
  function arrange(newCapture = false): void {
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
        canvas.setAttribute('aria-hidden', 'true')
        canvas.style.width = `${panel.w / WIDTH * 100}%`
        canvas.style.height = `${panel.h / HEIGHT * 100}%`
        canvases.set(key, canvas)
        parts!.append(canvas)
      }

      if (newCapture || (look === 'evergreen' && panel.x === EVERGREEN_SIDEBAR.x))
        paint(canvas, panel)

      canvas.style.left = `${panel.left / WIDTH * 100}%`
      canvas.style.top = `${panel.top / HEIGHT * 100}%`
      // Window corners follow a panel's destination, including after a swap.
      const left = panel.left === 0
      const right = panel.left + panel.w === WIDTH
      const top = panel.top === 0
      const bottom = panel.top + panel.h === HEIGHT
      const corners = [top && left, top && right, bottom && right, bottom && left]
      canvas.style.borderRadius = corners.map(outer => outer ? 'var(--window-radius)' : 'var(--inner-radius)').join(' ')

      // Offsets as fractions of the stage width, before the whole player scales.
      canvas.style.setProperty('--dx', String(((panel.left + panel.w / 2) / WIDTH - 0.5) * 0.024))
      canvas.style.setProperty('--dy', String(((panel.top + panel.h / 2) / HEIGHT - 0.5) * 0.0192))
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
    setEditing(editing)
  }

  function setEditing(on: boolean): void {
    editing = on
    stage!.classList.remove('peek')
    edit!.hidden = on
    if (on)
      stage!.classList.remove('hint')
    stage!.classList.toggle('active', on)
    parts!.classList.toggle('editing', on)
    // Disable immediately, but leave the buttons rendered for their exit.
    for (const button of handles.values())
      button.disabled = !on
  }

  // Offer the hint once, after the first editable capture is ready.
  function hint(): void {
    if (offered)
      return
    offered = true
    try {
      if (localStorage.getItem('rox-panels-hint'))
        return
      localStorage.setItem('rox-panels-hint', '1')
    }
    catch {
      // With storage blocked, keep it to once per page load.
    }
    if (!editing) {
      stage!.classList.add('hint')
      window.setTimeout(() => stage!.classList.remove('hint'), 4000)
    }
  }

  // The assembled window only needs one image. Keep the full-resolution
  // canvas copies out of the wipe, unless restoring a custom arrangement.
  let prepareTimer = 0
  function preparePanels(): void {
    if (!look || STILL[look] || canvases.size)
      return
    arrange(true)
    parts!.hidden = false
    stage!.classList.add('cut')
  }

  function show(image: HTMLImageElement, next: { look: string, light: boolean }): void {
    clearTimeout(prepareTimer)
    parts!.replaceChildren()
    canvases.clear()
    handles.clear()
    source = image
    look = next.look
    light = next.light
    shot!.src = image.src
    shot!.alt = alts[look] ?? shot!.alt
    parts!.hidden = true
    reset!.hidden = true
    stage!.classList.remove('cut', 'original', 'peek')

    if (STILL[look]) {
      stage!.classList.remove('hint')
      setEditing(false)
      return
    }

    if (editing || swaps[look]?.length)
      preparePanels()
    else
      prepareTimer = window.setTimeout(preparePanels, 550)
    hint()
  }

  // Start decoding on intent, before the browser captures the old view.
  // Retain just the three latest requests, including in-flight
  // decodes, so stepping back doesn't reload a full-size capture.
  const captures = new Map<string, Promise<HTMLImageElement | null>>()
  function capture(path: string): Promise<HTMLImageElement | null> {
    const cached = captures.get(path)
    if (cached)
      return cached

    const image = new Image()
    image.decoding = 'async'
    image.src = path
    const ready = image.decode().then(() => image).catch(() => {
      if (captures.get(path) === ready)
        captures.delete(path)
      return null
    })
    captures.set(path, ready)
    if (captures.size > 3)
      captures.delete(captures.keys().next().value!)
    return ready
  }

  let request = 0
  let near = true
  function load(): void {
    // Returning to the current shot must also cancel a pending switch.
    const ticket = ++request
    const next = wanted()
    if (!near || (next.look === look && next.light === light))
      return

    clearTimeout(prepareTimer)
    void capture(url(next.look, next.light)).then((image) => {
      if (image && ticket === request)
        show(image, next)
    })
  }

  document.addEventListener('rox:prepare', (event) => {
    const id = (event as CustomEvent<string>).detail
    if (near && id !== look)
      void capture(url(id, wanted().light))
  })

  // Switching looks down the page shouldn't fetch or cut an unseen player.
  new IntersectionObserver(([entry]) => {
    if (entry.isIntersecting !== near) {
      near = entry.isIntersecting
      if (!near)
        clearTimeout(prepareTimer)
      load()
    }
  }, { rootMargin: '400px 0px' }).observe(stage)

  stage.addEventListener('pointerenter', preparePanels)
  // Only preview a split on deliberate mouse motion. Closing the editor
  // with the pointer still on the picture leaves it fully assembled.
  stage.addEventListener('pointermove', (event) => {
    if (!editing && event.pointerType === 'mouse') {
      preparePanels()
      if (canvases.size)
        stage.classList.add('peek')
    }
  })
  for (const type of ['pointerleave', 'pointercancel'])
    stage.addEventListener(type, () => stage.classList.remove('peek'))

  // Clicking the artwork toggles the editor. A swap stays inside it.
  stage.addEventListener('click', (event) => {
    if ((event.target as Element).closest('button') || STILL[look])
      return
    preparePanels()
    setEditing(!editing)
    // Keep Escape scoped to the preview even after a pointer click.
    stage.focus({ preventScroll: true })
  })

  edit.addEventListener('click', (event) => {
    preparePanels()
    setEditing(true)

    // A keyboard press has no pointer detail. Focus goes to the first handle
    // so the next Tab isn't a hunt for it.
    if (event.detail === 0 && handles.size)
      parts.querySelector('button')?.focus()
    else
      stage.focus({ preventScroll: true })
  })

  // Run before other controls handle the click, without consuming it.
  document.addEventListener('click', (event) => {
    const target = event.target as Node
    if (editing && !stage.contains(target) && !edit.contains(target) && !reset.contains(target))
      setEditing(false)
  }, true)

  stage.parentElement!.addEventListener('keydown', (event) => {
    if (event.key !== 'Escape' || !editing)
      return

    setEditing(false)
    edit.focus()
  })

  reset.addEventListener('click', () => {
    swaps[look] = []
    arrange()
    if (editing)
      parts.querySelector('button')?.focus({ preventScroll: true })
    else
      edit.focus({ preventScroll: true })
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
