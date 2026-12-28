import { random } from '../lib/random'
import { still, whileActive } from './active'
import { pixel } from './colour'
import { bayer, CELL, pixelated } from './pixels'
import { accelerated, fallback, HEADER } from './ridge-renderer'

// ── Hero ridges ──

// The field of contour lines behind the home page hero, drawn
// in the look's colours. The lines travel left from the first frame.
// The opening draw only controls how much of each line we can see.

// Fixed, so every visit gets the composition that was tuned.
const SEED = 0x2B1D9E

const LINES = 132
const SAMPLES = 721
const SPEED = 0.03 // frame widths per animation second
const MOTION_RATE = 0.5 // Slow the drift and ripples together, independent of the reveal.
const INTRO_MS = 1900
const FRAME_MS = 1000 / 60
const STEP = 16
const STRIDE = HEADER + SAMPLES

interface Line {
  // Where the line sits in the ribbon's depth, 0 at the top edge.
  s: number
  alpha: number
  // 0 the look's colour, 1 its ink, 2 a neutral grey, drawn dotted.
  ink: number
  // When the line starts to draw, as a share of the intro.
  delay: number
  // Rolling window of noise samples plus one for subpixel interpolation.
  v: Float32Array
  begin: number
  end: number
}

// Catmull-Rom around a continuous loop of evenly spaced knots.
function curve(knots: number[], x: number): number {
  const n = knots.length
  const i = Math.floor(x)
  const t = x - i
  const p0 = knots[(i + n - 1) % n]
  const p1 = knots[i % n]
  const p2 = knots[(i + 1) % n]
  const p3 = knots[(i + 2) % n]

  return p1 + 0.5 * t * (p2 - p0 + t * (2 * p0 - 5 * p1 + 4 * p2 - p3 + t * (3 * (p1 - p2) + p3 - p0)))
}

function perlin(next: () => number): (x: number, y: number) => number {
  const perm = new Uint8Array(512)
  const order = Array.from({ length: 256 }, (_, i) => i)
  for (let i = 255; i > 0; i--) {
    const j = Math.floor(next() * (i + 1))
    ;[order[i], order[j]] = [order[j], order[i]]
  }
  for (let i = 0; i < 512; i++)
    perm[i] = order[i & 255]

  const grad = (hash: number, x: number, y: number): number => {
    const h = hash & 7
    const a = h < 4 ? x : y
    const b = h < 4 ? y : x
    return ((h & 1) ? -a : a) + ((h & 2) ? -2 * b : 2 * b)
  }
  const fade = (t: number): number => t * t * t * (t * (t * 6 - 15) + 10)

  return (x, y) => {
    const xi = Math.floor(x)
    const yi = Math.floor(y)
    const xf = x - xi
    const yf = y - yi
    const X = xi & 255
    const Y = yi & 255
    const u = fade(xf)
    const w = fade(yf)

    const aa = perm[perm[X] + Y]
    const ab = perm[perm[X] + Y + 1]
    const ba = perm[perm[X + 1] + Y]
    const bb = perm[perm[X + 1] + Y + 1]

    const top = grad(aa, xf, yf) + u * (grad(ba, xf - 1, yf) - grad(aa, xf, yf))
    const bottom = grad(ab, xf, yf - 1) + u * (grad(bb, xf - 1, yf - 1) - grad(ab, xf, yf - 1))
    return (top + w * (bottom - top)) * 0.35
  }
}

// Folds along the top of the ribbon and the depth of the fan below them.
// The two loops have different lengths so the folds keep changing shape.
const CREST = [0.06, -0.09, -0.03, 0.02, 0.09, 0.01, 0.04, -0.03, 0, -0.08, 0.05, -0.04, -0.06]
const FAN = [0.36, 0.52, 0.32, 0.22, 0.2, 0.3, 0.34, 0.52, 0.57, 0.25, 0.31]

function makeLines(): { lines: Line[], height: (line: Line, i: number) => number } {
  const next = random(SEED)
  const noise = perlin(next)

  // Uneven spacing with the odd wide gap, so the lines gather into bands
  // with dark channels between them.
  const steps: number[] = []
  for (let k = 0; k < LINES; k++)
    steps.push(next() < 0.05 ? 5 + next() * 4 : 0.5 + next())
  const total = steps.reduce((sum, step) => sum + step, 0)

  let at = 0
  const lines: Line[] = steps.map((step) => {
    at += step
    const s = (at / total) ** 1.2
    const pick = next()

    return {
      s,
      alpha: 0.3 + next() * 0.6,
      ink: pick < 0.62 ? 0 : pick < 0.8 ? 1 : 2,
      delay: s * 0.22 + next() * 0.05,
      v: new Float32Array(SAMPLES + 1),
      begin: 0,
      end: 0,
    }
  })

  const height = (line: Line, i: number): number => {
    const u = i / (SAMPLES - 1)

    // Bands drift across one another along the ribbon.
    const s = Math.min(Math.max(line.s + 0.07 * noise(u * 2.3, line.s * 1.7 + 11), 0), 1)
    const x = u * 8
    const y = s * 4

    let fbm = 0
    let amp = 1
    let freq = 1
    for (let o = 0; o < 4; o++) {
      fbm += amp * noise(x * freq, y * freq + o * 17)
      amp *= 0.42
      freq *= 2.2
    }

    // Folded noise makes sharp crests that point up, like peaks on a plot.
    const crest = 1 - Math.abs(noise(x * 1.7 + 40, y * 1.7))
    const rise = 0.6 * fbm + 0.8 * crest * crest - 0.3

    return (s - line.s) * 0.36 - rise * 0.09
  }

  return { lines, height }
}

function easeOut(t: number): number {
  return 1 - (1 - t) ** 3
}

// The glow behind the lines on Llama, dithered on the grid the lines are drawn
// on. The same two ellipses as .art::before in Opening.svelte, which it covers
// for. The canvas takes the look's hue from the same filter.
const GLOWS = [[0.31, 0.57, 0.43, 0.52], [0.71, 0.46, 0.46, 0.51]]
const GLOW_STEPS = 12

function paintGlow(canvas: HTMLCanvasElement, css: string): void {
  const ctx = canvas.getContext('2d')
  if (!ctx)
    return

  const { width, height } = canvas
  ctx.fillStyle = css
  ctx.fillRect(0, 0, 1, 1)
  const [r, g, b, a] = ctx.getImageData(0, 0, 1, 1).data
  const image = ctx.createImageData(width, height)

  for (let y = 0; y < height; y++) {
    for (let x = 0; x < width; x++) {
      let clear = 1
      for (const [cx, cy, rx, ry] of GLOWS) {
        const away = Math.hypot(((x + 0.5) / width - cx) / rx, ((y + 0.5) / height - cy) / ry)
        clear *= 1 - a / 255 * Math.max(0, 1 - away)
      }

      const alpha = Math.floor((1 - clear) * GLOW_STEPS + bayer(x, y)) / GLOW_STEPS
      image.data.set([r, g, b, alpha * 255], (y * width + x) * 4)
    }
  }
  ctx.putImageData(image, 0, 0)
}

export function wireRidges(): void {
  const art = document.querySelector<HTMLElement>('[data-ridges]')
  if (!art)
    return

  const field = new Float32Array(STRIDE * LINES)
  let renderer = accelerated(field, LINES) ?? fallback(field, LINES)
  if (!renderer)
    return
  art.append(renderer.canvas)

  const glow = document.createElement('canvas')
  glow.className = 'glow'

  const { lines, height } = makeLines()
  const flow = perlin(random(SEED + 1))
  // Leave a dip behind the player while the folds travel across both sides.
  const base = Float32Array.from({ length: SAMPLES }, (_, i) => {
    const u = i / (SAMPLES - 1)
    return 0.4 - 0.14 * u + 0.12 * Math.sin(u * Math.PI)
  })
  const crest = new Float32Array(SAMPLES)
  const fan = new Float32Array(SAMPLES)
  let elapsed = 0
  let revealed = still.matches

  let width = 0
  let tall = 0

  function stroke(out: Float32Array, line: Line, row: number, seconds: number, progress: number): void {
    const own = Math.min(Math.max((progress - line.delay) / 0.73, 0), 1)
    const count = Math.round(easeOut(own) * (SAMPLES - 1))
    out[row] = count
    out[row + 1] = line.ink
    out[row + 2] = line.alpha
    if (!count)
      return

    // Extend the rolling window in both directions during the reveal so
    // the first few frames don't have to generate the entire landscape.
    const offset = seconds * SPEED * (SAMPLES - 1)
    const start = Math.floor(offset)
    const fraction = offset - start
    const { v } = line
    const begin = start + SAMPLES - 1 - count
    for (let i = begin; i < line.begin; i++)
      v[i % v.length] = height(line, i)
    for (let i = Math.max(line.end, begin); i < start + v.length; i++)
      v[i % v.length] = height(line, i)
    line.begin = begin
    line.end = start + v.length

    // The broader swell travels a little faster than the fine contours.
    // Interpolate it between knots fixed to the right edge, so extending
    // the reveal never changes the portion that's already on screen.
    const deep = line.s * 1.75 + seconds * 0.063
    const shallow = line.s * 3.8 - seconds * 0.085 + 17
    const swell = (u: number): number =>
      0.13 * flow(u * 3.6 + seconds * 0.14, deep) + 0.036 * flow(u * 10.2 + seconds * 0.24, shallow)
    let y = swell(1)
    let dy = 0
    for (let j = 0; j <= count; j++) {
      const i = SAMPLES - 1 - j
      if (i > 0 && j % STEP === 0) {
        const span = Math.min(STEP, i)
        dy = (swell((i - span) / (SAMPLES - 1)) - y) / span
      }
      const k = (start + i) % v.length
      const detail = v[k] + fraction * (v[(k + 1) % v.length] - v[k])
      out[row + HEADER + j] = crest[i] + fan[i] * line.s + detail + y
      y += dy
    }
  }

  // Reads each colour through a 1px canvas, which turns color-mix() and any
  // other syntax the browser knows into plain channels.
  function colours(): number[][] {
    const probe = document.createElement('canvas').getContext('2d', { willReadFrequently: true })
    const style = getComputedStyle(art!)
    const light = document.documentElement.classList.contains('light')

    return ['--accent', '--accent-text', '--text-faint'].map((name, i) => {
      const strength = (light ? 1 : 0.85) * (i === 2 ? 0.7 : 1)
      if (!probe)
        return [0.5, 0.5, 0.5, strength]

      probe.clearRect(0, 0, 1, 1)
      const [r, g, b] = pixel(probe, style.getPropertyValue(name).trim() || '#888')
      return [r, g, b, strength]
    })
  }

  function setup(): void {
    const box = art!.getBoundingClientRect()
    const hard = pixelated()
    // Keep high-DPI screens sharp without repainting a full 4K surface. Llama
    // gets one pixel to a cell, scaled up unsmoothed.
    const dpr = hard ? 1 / CELL : Math.min(window.devicePixelRatio || 1, 2, Math.sqrt(3_000_000 / (box.width * box.height)))
    width = Math.round(box.width)
    tall = Math.round(box.height)
    const { canvas } = renderer!
    const w = Math.max(1, Math.round(box.width * dpr))
    const h = Math.max(1, Math.round(box.height * dpr))
    if (canvas.width !== w || canvas.height !== h) {
      canvas.width = w
      canvas.height = h
    }
    renderer!.setup(dpr, colours(), hard)

    art!.classList.toggle('pixelated', hard)
    if (hard) {
      glow.width = w
      glow.height = h
      paintGlow(glow, getComputedStyle(art!).getPropertyValue('--glow').trim())
      art!.prepend(glow)
    }
    else {
      glow.remove()
    }
  }

  function sample(out: Float32Array, seconds: number, progress: number): void {
    for (let i = 0; i < SAMPLES; i++) {
      const x = 10 * (i / (SAMPLES - 1) + seconds * SPEED)
      crest[i] = base[i] + curve(CREST, x)
      fan[i] = curve(FAN, x)
    }
    for (let i = 0; i < lines.length; i++)
      stroke(out, lines[i], i * STRIDE, seconds, progress)
  }

  // Once revealed, the landscape moves one sample every ~93ms. Generate
  // only those poses and interpolate between them at display cadence.
  const rate = SPEED * (SAMPLES - 1)
  let from = new Float32Array(field.length)
  let to = new Float32Array(field.length)
  let column = -1

  function paint(): void {
    const seconds = elapsed / 1000 * MOTION_RATE
    if (!revealed) {
      sample(field, seconds, elapsed / INTRO_MS)
    }
    else {
      const position = seconds * rate
      const index = Math.floor(position)
      if (index !== column) {
        if (column >= 0 && index === column + 1) {
          const spare = from
          from = to
          to = spare
        }
        else {
          sample(from, index / rate, 1)
        }
        sample(to, (index + 1) / rate, 1)
        column = index
      }
      const mix = position - index
      for (let i = 0; i < field.length; i++)
        field[i] = from[i] + (to[i] - from[i]) * mix
    }
    renderer!.draw()
  }

  let last = 0
  let next = 0
  let frameId = 0
  let dirty = true

  function tick(now: number): void {
    frameId = requestAnimationFrame(tick)
    if (now + 1 < next)
      return

    elapsed += last ? Math.min(now - last, 100) : 16
    last = now
    next = now - next < FRAME_MS ? next + FRAME_MS : now + FRAME_MS
    if (!revealed && elapsed >= INTRO_MS) {
      revealed = true
      performance.mark('rox:ridges')
    }
    paint()
  }

  const sight = whileActive(art, update)

  function update(): void {
    const on = sight.active
    if (on && dirty && renderer) {
      setup()
      if (still.matches)
        revealed = true
      paint()
      dirty = false
    }

    if (on && !still.matches && renderer) {
      if (!frameId)
        frameId = requestAnimationFrame(tick)
    }
    else {
      cancelAnimationFrame(frameId)
      frameId = last = next = 0
    }
  }

  function refresh(): void {
    dirty = true
    update()
  }

  renderer.canvas.addEventListener('webglcontextlost', () => {
    renderer?.canvas.remove()
    renderer = fallback(field, LINES)
    if (renderer)
      art.append(renderer.canvas)
    refresh()
  })

  still.addEventListener('change', refresh)
  // Inside the transition update so the new snapshot has the new colours.
  document.addEventListener('rox:appearance', refresh)

  let timer = 0
  new ResizeObserver(() => {
    clearTimeout(timer)
    timer = window.setTimeout(() => {
      const box = art.getBoundingClientRect()
      if (Math.round(box.width) !== width || Math.round(box.height) !== tall)
        refresh()
    }, 150)
  }).observe(art)
}
