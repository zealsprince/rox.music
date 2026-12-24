// The stage's capture cut into its panels: a canvas per panel and a swap
// handle per seam, placed for the arrangement each workspace keeps while the
// page is open, and the edit mode that hands the handles over.

import { EVERGREEN_SIDEBAR, HEIGHT, layout, STILL, WIDTH } from '../lib/docks'
import { paintPanel } from './stage-paint'

const ICON_X = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M8 3 4 7l4 4"/><path d="M4 7h16"/><path d="m16 21 4-4-4-4"/><path d="M20 17H4"/></svg>'
const ICON_Y = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m21 16-4 4-4-4"/><path d="M17 20V4"/><path d="m3 8 4-4 4 4"/><path d="M7 4v16"/></svg>'

export interface Board {
  // The look and theme of the capture on show, empty until the first.
  readonly look: string
  readonly light: boolean
  readonly editing: boolean
  // How many canvases and handles are laid out.
  readonly canvases: number
  readonly handles: number
  show: (image: HTMLImageElement, next: { look: string, light: boolean }) => void
  preparePanels: () => void
  setEditing: (on: boolean) => void
  // Puts the current workspace back as captured.
  restore: () => void
  cancelPrepare: () => void
}

export function createBoard(stage: HTMLElement, shot: HTMLImageElement, parts: HTMLElement, edit: HTMLButtonElement, reset: HTMLButtonElement): Board {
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
        parts.append(canvas)
      }

      if (newCapture || (look === 'evergreen' && panel.x === EVERGREEN_SIDEBAR.x))
        paintPanel(canvas, source, panel, look, light)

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
        const name = (handle.horizontal ? stage.dataset.swapX : stage.dataset.swapY) ?? ''
        button.setAttribute('aria-label', name)
        button.title = name
        button.addEventListener('click', () => {
          const list = swaps[look] ?? []
          swaps[look] = list.includes(handle.swap) ? list.filter(s => s !== handle.swap) : [...list, handle.swap]
          arrange()
        })
        handles.set(handle.swap, button)
        parts.append(button)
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

    stage.classList.toggle('original', current.length === 0)
    reset.hidden = current.length === 0
    setEditing(editing)
  }

  function setEditing(on: boolean): void {
    editing = on
    stage.classList.remove('peek')
    edit.hidden = on
    if (on)
      stage.classList.remove('hint')
    stage.classList.toggle('active', on)
    parts.classList.toggle('editing', on)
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
      stage.classList.add('hint')
      window.setTimeout(() => stage.classList.remove('hint'), 4000)
    }
  }

  // The assembled window only needs one image. Keep the full-resolution
  // canvas copies out of the switch, unless restoring a custom arrangement.
  let prepareTimer = 0
  function preparePanels(): void {
    if (!look || STILL[look] || canvases.size)
      return
    arrange(true)
    parts.hidden = false
    stage.classList.add('cut')
  }

  function show(image: HTMLImageElement, next: { look: string, light: boolean }): void {
    clearTimeout(prepareTimer)
    parts.replaceChildren()
    canvases.clear()
    handles.clear()
    source = image
    look = next.look
    light = next.light
    shot.src = image.src
    shot.alt = alts[look] ?? shot.alt
    parts.hidden = true
    reset.hidden = true
    stage.classList.remove('cut', 'original', 'peek')

    if (STILL[look]) {
      stage.classList.remove('hint')
      setEditing(false)
      return
    }

    if (editing || swaps[look]?.length)
      preparePanels()
    else
      prepareTimer = window.setTimeout(preparePanels, 550)
    hint()
  }

  return {
    get look() {
      return look
    },
    get light() {
      return light
    },
    get editing() {
      return editing
    },
    get canvases() {
      return canvases.size
    },
    get handles() {
      return handles.size
    },
    show,
    preparePanels,
    setEditing,
    restore(): void {
      swaps[look] = []
      arrange()
    },
    cancelPrepare(): void {
      clearTimeout(prepareTimer)
    },
  }
}
