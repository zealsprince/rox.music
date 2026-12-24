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

export function colourReader(root: HTMLElement): (css: string) => Rgb {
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
