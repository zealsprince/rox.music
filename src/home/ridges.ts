// ── Hero ridges ──

// The field of contour lines behind the home page hero, drawn on a 2D canvas
// in the look's colours. On first sight the lines plot in from the left, then
// two currents travel through the field at different depths and speeds.

// Fixed, so every visit gets the composition that was tuned.
const SEED = 0x2B1D9E

const LINES = 132
const SAMPLES = 960
const INTRO_MS = 1900
const FRAME_MS = 1000 / 24
const STEP = 16

// Shape of the ribbon across the frame, sampled at u = 0, 0.1 ... 1. `TOP`
// is its upper edge and `DEPTH` how far its lines fan below that, both as a
// share of the frame's height. The top band and the left column stay clear
// for the headline and the pitch. The ribbon climbs behind the player and
// pinches into a peak near the right edge.
const TOP = [0.87, 0.865, 0.855, 0.835, 0.79, 0.68, 0.52, 0.35, 0.2, 0.13, 0.23]
const DEPTH = [0.12, 0.125, 0.135, 0.165, 0.23, 0.35, 0.47, 0.57, 0.56, 0.2, 0.33]
// How rugged the lines are, from smooth swells on the left to broken ridges.
const RUGGED = [0.006, 0.007, 0.009, 0.013, 0.02, 0.03, 0.04, 0.048, 0.05, 0.042, 0.036]

interface Line {
  // Where the line sits in the ribbon's depth, 0 at the top edge.
  s: number
  alpha: number
  // 0 the look's colour, 1 its ink, 2 a neutral grey, drawn dotted.
  ink: number
  // When the line starts to draw, as a share of the intro.
  delay: number
  v: Float32Array
  // Samples worked out so far, and samples on the canvas.
  known: number
  drawn: number
}

function random(seed: number): () => number {
  let a = seed
  return () => {
    a = (a + 0x6D2B79F5) | 0
    let t = Math.imul(a ^ (a >>> 15), 1 | a)
    t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296
  }
}

// Catmull-Rom through evenly spaced knots on 0..1.
function curve(knots: number[], u: number): number {
  const last = knots.length - 1
  const x = Math.min(Math.max(u, 0), 1) * last
  const i = Math.min(Math.floor(x), last - 1)
  const t = x - i
  const p0 = knots[Math.max(i - 1, 0)]
  const p1 = knots[i]
  const p2 = knots[i + 1]
  const p3 = knots[Math.min(i + 2, last)]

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

// In the centred layout the music player masks the middle of the field.
// Leave a fold visible on either side, rising from left to right.
const CREST = [0.47, 0.33, 0.42, 0.52, 0.58, 0.48, 0.42, 0.29, 0.26, 0.18, 0.32]
const FAN = [0.36, 0.52, 0.32, 0.22, 0.2, 0.3, 0.34, 0.52, 0.57, 0.25, 0.31]

function makeLines(centred: boolean): { lines: Line[], height: (line: Line, i: number) => number } {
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
      v: new Float32Array(SAMPLES),
      known: 0,
      drawn: 0,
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

    if (centred)
      return curve(CREST, u) + curve(FAN, u) * s - rise * (0.062 + 0.036 * Math.cos(u * 7))

    return curve(TOP, u) + curve(DEPTH, u) * s - curve(RUGGED, u) * rise * 2.2
  }

  return { lines, height }
}

function easeOut(t: number): number {
  return 1 - (1 - t) ** 3
}

export function wireRidges(): void {
  const art = document.querySelector<HTMLElement>('[data-ridges]')
  if (!art)
    return

  const canvas = document.createElement('canvas')
  const ctx = canvas.getContext('2d')
  if (!ctx)
    return

  art.append(canvas)

  const centred = !document.documentElement.dataset.hero
  const { lines, height } = makeLines(centred)
  const narrow = matchMedia('(max-width: 950px)')
  const phone = matchMedia('(max-width: 520px)')
  const still = matchMedia('(prefers-reduced-motion: reduce)')
  const flow = perlin(random(SEED + 1))
  let seconds = 0

  // Frame in device pixels, and the three line colours as gradients that
  // fade towards the calm left.
  let frame = { x: 0, y: 0, w: 0, h: 0 }
  let inks: CanvasGradient[] = []
  // The grey lines are plotted as points.
  let dots: number[] = []
  let width = 0
  let tall = 0

  function work(line: Line, to: number): void {
    for (let i = line.known; i < to; i++)
      line.v[i] = height(line, i)
    line.known = Math.max(line.known, to)
  }

  function stroke(line: Line, from: number, to: number): void {
    if (to - from < 1)
      return

    work(line, to + 1)
    ctx!.globalAlpha = line.alpha
    ctx!.strokeStyle = inks[line.ink]
    ctx!.setLineDash(line.ink === 2 ? dots : [])
    ctx!.beginPath()
    // Keep the fine detail of the original trace. Sample the moving field
    // every 16 points and interpolate between them. Nearby contours share
    // the swell, but it runs through the depth of the fan at an angle.
    const gain = Math.min(seconds / 2.5, 1)
    const deep = line.s * 1.75 + seconds * 0.063
    const shallow = line.s * 3.8 - seconds * 0.085 + 17
    let x = 0
    let y = gain * (0.116 * flow(-seconds * 0.104, deep) + 0.036 * flow(seconds * 0.136, shallow))
    let dx = 0
    let dy = 0
    for (let i = from; i <= to; i++) {
      if (seconds && i < to && i % STEP === 0) {
        const span = Math.min(STEP, to - i)
        const u = (i + span) / (SAMPLES - 1)
        const swell = flow(u * 3.6 - seconds * 0.104, deep)
        const ripple = flow(u * 10.2 + seconds * 0.136, shallow)
        // Pin the two outer ends horizontally, so no gaps open at the edges.
        dx = (gain * Math.min(1, u * 12, (1 - u) * 12) * 0.026 * swell - x) / span
        dy = (gain * (0.116 * swell + 0.036 * ripple) - y) / span
      }
      const px = frame.x + (i / (SAMPLES - 1) + x) * frame.w
      const py = frame.y + (line.v[i] + y) * frame.h
      x += dx
      y += dy
      if (i === from)
        ctx!.moveTo(px, py)
      else
        ctx!.lineTo(px, py)
    }
    ctx!.stroke()
  }

  // Reads each colour through a 1px canvas, which turns color-mix() and any
  // other syntax the browser knows into plain channels.
  function colours(): number[][] {
    const probe = document.createElement('canvas').getContext('2d', { willReadFrequently: true })
    const style = getComputedStyle(art!)

    return ['--accent', '--accent-text', '--text-faint'].map((name) => {
      if (!probe)
        return [128, 128, 128]

      probe.clearRect(0, 0, 1, 1)
      probe.fillStyle = style.getPropertyValue(name).trim() || '#888'
      probe.fillRect(0, 0, 1, 1)
      return [...probe.getImageData(0, 0, 1, 1).data.slice(0, 3)]
    })
  }

  function setup(): void {
    const box = art!.getBoundingClientRect()
    // Keep high-DPI screens sharp without repainting a full 4K surface.
    const dpr = Math.min(window.devicePixelRatio || 1, 2, Math.sqrt(3_000_000 / (box.width * box.height)))
    width = Math.round(box.width)
    tall = Math.round(box.height)
    canvas.width = Math.round(box.width * dpr)
    canvas.height = Math.round(box.height * dpr)

    // Stacked, the field sits under the player at the old image's crop: a
    // share of the section's height, anchored to the bottom.
    if (!centred && narrow.matches) {
      const h = canvas.height * (phone.matches ? 0.53 : 0.64)
      const w = h * 1.875
      frame = { x: (canvas.width - w) * (phone.matches ? 0.54 : 0.64), y: canvas.height - h, w, h }
    }
    else {
      frame = { x: 0, y: 0, w: canvas.width, h: canvas.height }
    }

    ctx!.lineWidth = dpr > 1.4 ? 0.8 * dpr : 1
    dots = [dpr, 3 * dpr]
    ctx!.lineJoin = 'round'
    ctx!.lineCap = 'round'

    const light = document.documentElement.classList.contains('light')
    inks = colours().map(([r, g, b], i) => {
      const gradient = ctx!.createLinearGradient(frame.x, 0, frame.x + frame.w, 0)
      const strength = (light ? 1 : 0.85) * (i === 2 ? 0.7 : 1)
      gradient.addColorStop(0, `rgba(${r},${g},${b},${(centred ? 0.85 : 0.4) * strength})`)
      gradient.addColorStop(0.5, `rgba(${r},${g},${b},${strength})`)
      gradient.addColorStop(1, `rgba(${r},${g},${b},${strength})`)
      return gradient
    })
  }

  function paint(): void {
    ctx!.clearRect(0, 0, canvas.width, canvas.height)
    for (const line of lines)
      stroke(line, 0, line.drawn)
  }

  let elapsed = 0
  let last = 0
  let next = 0
  let frameId = 0
  let visible = false
  let dirty = true

  function tick(now: number): void {
    frameId = requestAnimationFrame(tick)
    if (now < next)
      return

    const dt = last ? Math.min(now - last, 100) : 16
    last = now
    if (elapsed >= INTRO_MS) {
      // Leave the gradients and the canvas allocation alone during motion.
      next = Math.max(next + FRAME_MS, now + FRAME_MS / 2)
      seconds += dt / 1000
      paint()
      return
    }

    elapsed += dt
    const t = Math.min(elapsed / INTRO_MS, 1)
    for (const line of lines) {
      const own = Math.min(Math.max((t - line.delay) / (1 - 0.27), 0), 1)
      const to = Math.round(easeOut(own) * (SAMPLES - 1))
      stroke(line, line.drawn, to)
      line.drawn = Math.max(line.drawn, to)
    }

    if (t === 1) {
      performance.mark('rox:ridges')
      next = now + FRAME_MS
    }
  }

  function update(): void {
    const on = visible && !document.hidden
    if (on && dirty) {
      setup()
      if (still.matches) {
        elapsed = INTRO_MS
        for (const line of lines)
          line.drawn = SAMPLES - 1
      }
      paint()
      dirty = false
    }

    if (on && !still.matches) {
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

  new IntersectionObserver(([entry]) => {
    visible = entry.isIntersecting
    update()
  }).observe(art)

  document.addEventListener('visibilitychange', update)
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
