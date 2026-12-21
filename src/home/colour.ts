// A CSS colour as 0..1 RGB, read back off a 1px canvas, so color-mix() and
// any other syntax the browser knows come out as plain channels. Both the
// home bundle and the Milkdrop bundle use it. The caller brings the context
// and anything it has to do to it first: clearing it, or resetting its fill.

export type Rgb = [number, number, number]

export function pixel(ctx: CanvasRenderingContext2D, css: string): Rgb {
  ctx.fillStyle = css
  ctx.fillRect(0, 0, 1, 1)
  const [r, g, b] = ctx.getImageData(0, 0, 1, 1).data

  return [r / 255, g / 255, b / 255]
}
