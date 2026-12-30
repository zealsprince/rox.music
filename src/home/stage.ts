// ── The player that comes apart ──

// The hero's player. It follows the page's look and theme with the matching
// capture, splits into its panels on deliberate mouse motion, and opens an
// editor where the panels swap places. stage-capture.ts picks and decodes the
// files, stage-board.ts owns the cut-up copy, and this wires them to the page.

import { STILL } from '../lib/docks'
import { createBoard } from './stage-board'
import { stageCaptures } from './stage-capture'

const root = document.documentElement

export function wireStage(): void {
  const stage = document.querySelector<HTMLElement>('[data-stage]')
  const shot = stage?.querySelector<HTMLImageElement>('[data-stage-shot]')
  const parts = stage?.querySelector<HTMLElement>('[data-stage-parts]')
  const reset = document.querySelector<HTMLButtonElement>('[data-stage-reset]')
  const fitted = document.querySelector<HTMLElement>('[data-stage-fitted]')
  if (!stage || !shot || !parts || !reset || !fitted)
    return

  // Layout widths, so the player's own scale doesn't count.
  const measure = (): void => {
    if (stage.offsetWidth && fitted.offsetWidth)
      stage.style.setProperty('--fit', String(fitted.offsetWidth / stage.offsetWidth))
  }
  const sizes = new ResizeObserver(measure)
  sizes.observe(stage)
  sizes.observe(fitted)
  measure()

  const board = createBoard(stage, shot, parts, reset)
  const { url, capture } = stageCaptures(stage, shot)

  const wanted = (): { look: string, light: boolean } => ({
    look: root.dataset.look || 'default',
    light: root.classList.contains('light'),
  })

  let request = 0
  let near = true
  function load(): void {
    // Returning to the current shot must also cancel a pending switch.
    const ticket = ++request
    const next = wanted()
    if (!near || (next.look === board.look && next.light === board.light))
      return

    board.cancelPrepare()
    void capture(url(next.look, next.light)).then((image) => {
      if (image && ticket === request)
        board.show(image, next)
    })
  }

  document.addEventListener('rox:prepare', (event) => {
    const { look, light } = (event as CustomEvent<{ look: string, light: boolean }>).detail
    if (near && (look !== board.look || light !== board.light))
      void capture(url(look, light))
  })

  // Switching looks down the page shouldn't fetch or cut an unseen player.
  new IntersectionObserver(([entry]) => {
    if (entry.isIntersecting !== near) {
      near = entry.isIntersecting
      if (!near)
        board.cancelPrepare()
      load()
    }
  }, { rootMargin: '400px 0px' }).observe(stage)

  stage.addEventListener('pointerenter', board.preparePanels)
  // Only preview a split on deliberate mouse motion. Closing the editor
  // with the pointer still on the picture leaves it fully assembled.
  stage.addEventListener('pointermove', (event) => {
    if (!board.editing && event.pointerType === 'mouse') {
      board.preparePanels()
      if (board.canvases)
        stage.classList.add('peek')
    }
  })
  for (const type of ['pointerleave', 'pointercancel'])
    stage.addEventListener(type, () => stage.classList.remove('peek'))

  // Clicking the artwork toggles the editor. A swap stays inside it.
  stage.addEventListener('click', (event) => {
    if ((event.target as Element).closest('button') || STILL[board.look])
      return
    board.preparePanels()
    board.setEditing(!board.editing)
    // Keep Escape scoped to the preview even after a pointer click.
    stage.focus({ preventScroll: true })
  })

  // Run before other controls handle the click, without consuming it.
  document.addEventListener('click', (event) => {
    const target = event.target as Node
    if (board.editing && !stage.contains(target) && !reset.contains(target))
      board.setEditing(false)
  }, true)

  stage.parentElement!.addEventListener('keydown', (event) => {
    if (event.key !== 'Escape' || !board.editing)
      return

    board.setEditing(false)
    stage.focus({ preventScroll: true })
  })

  reset.addEventListener('click', () => {
    board.restore()
    if (board.editing)
      parts.querySelector('button')?.focus({ preventScroll: true })
    else
      stage.focus({ preventScroll: true })
  })

  document.addEventListener('rox:appearance', load)
  load()
}
