// Paints one panel of a stage capture onto its canvas, with the touch-ups a
// look needs once its panels can move apart.

import type { Panel } from '../lib/docks'
import { EVERGREEN_SIDEBAR, WIDTH } from '../lib/docks'

export function paintPanel(canvas: HTMLCanvasElement, source: HTMLImageElement, panel: Panel, look: string, light: boolean): void {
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
    if (x === 0 && y === 41)
      ctx.fillRect(width - 1, 0, 1, height)
    if (y === 590)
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
