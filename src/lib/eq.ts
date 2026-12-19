// The equalizer's combined response: the same peaking filters as
// rox-playback/src/eq.rs, evaluated for a 48 kHz source at the default Q. It
// draws a curve and makes no sound.

export const BANDS = [32, 64, 125, 250, 500, 1000, 2000, 4000, 8000, 16000]

export const PRESETS = [
  { id: 'loudness', gains: [7, 5, 3, 0, -3, -4, -1, 3, 5, 6] },
  { id: 'vocals', gains: [-5, -4, -2, 0, 2, 4, 5, 3, 0, -2] },
  { id: 'flat', gains: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0] },
]

const ANGULAR = 2 * Math.PI / 48000
const STEPS = 400

// 20 Hz to 20 kHz on a log axis.
function logHz(share: number): number {
  return 20 * 1000 ** share
}

function angles(hz: number[]): { sin: number, cos: number }[] {
  return hz.map(f => ({ sin: Math.sin(f * ANGULAR), cos: Math.cos(f * ANGULAR) }))
}

const POINTS = angles(Array.from({ length: STEPS + 1 }, (_, i) => logHz(i / STEPS)))

function evaluate(gains: number[], points: { sin: number, cos: number }[]): number[] {
  // Dividing numerator and denominator by exp(-jw) leaves the same real part
  // on both sides. The imaginary parts differ by the band amplitude.
  const filters = BANDS.map((hz, i) => {
    const alpha = Math.sin(hz * ANGULAR) / (2 * Math.SQRT2)
    return { centre: Math.cos(hz * ANGULAR), alpha, gain: 10 ** (gains[i] / 20) }
  })

  return points.map(({ sin, cos }) => {
    let power = 1
    for (const { centre, alpha, gain } of filters) {
      const real = (cos - centre) ** 2
      const imaginary = (alpha * sin) ** 2
      power *= (real + imaginary * gain) / (real + imaginary / gain)
    }
    return 10 * Math.log10(power)
  })
}

/** Gain in dB at each point of the axis, for ten band gains in dB. */
export function response(gains: number[]): number[] {
  return evaluate(gains, POINTS)
}

/** The response as an SVG path in an 800 x 240 box, 0 dB on the centre line. */
export function responsePath(gains: number[]): string {
  return response(gains)
    .map((db, i) => `${i ? 'L' : 'M'}${i * 2} ${(120 - db * 6).toFixed(2)}`)
    .join(' ')
}

// ── Spectrum backdrop ──

const SPECTRUM_BARS = 72
const SPECTRUM_HZ = Array.from({ length: SPECTRUM_BARS }, (_, i) => logHz((i + 0.5) / SPECTRUM_BARS))
const SPECTRUM_POINTS = angles(SPECTRUM_HZ)

// A made-up mix in dB: a bass hump near 50 Hz and a top that falls away.
// Nothing here is measured.
const SPECTRUM_BASE = SPECTRUM_HZ.map((hz, i) => {
  const octave = Math.log2(hz / 1000)
  return -40 - 3.2 * octave + 6 * Math.exp(-((octave + 4.3) ** 2)) + Math.sin(i * 2.7) * 2.2
})

// The bars fill at most this share of the plot, so a +12 dB band still lands
// well under the top edge.
const SPECTRUM_TOP = 0.56

/**
 * Bars for the backdrop in the same 800 x 240 box, with the curve applied.
 * `time` in seconds moves them a little. 0 gives the still drawing.
 */
export function spectrumPath(gains: number[], time = 0): string {
  const shaped = evaluate(gains, SPECTRUM_POINTS)
  const step = 800 / SPECTRUM_BARS
  let path = ''

  for (let i = 0; i < SPECTRUM_BARS; i++) {
    const wobble = time ? Math.sin(time * (2.1 + (i % 7) * 0.53) + i * 1.7) * 3.4 : 0
    const db = SPECTRUM_BASE[i] + shaped[i] + wobble
    const height = Math.min(1, Math.max(0, (db + 60) / 60)) * 240 * SPECTRUM_TOP

    if (height > 0.5)
      path += `M${(i * step + step / 2).toFixed(1)} 240V${(240 - height).toFixed(1)}`
  }

  return path
}

// ── Crossfade drawing ──

const BARS = 180

// A fixed, made-up envelope. The same shape reads as two different tracks when
// one of them runs backwards.
const LEVELS = Array.from({ length: BARS }, (_, i) =>
  0.55 + Math.cos(i * 27) * 0.15 + Math.sin(i * 0.38) * 0.17 + Math.cos(i * 13) * 0.09)

function round(value: number): number {
  return Math.round(value * 10) / 10
}

/** Pixels per second on the crossfade's time axis. */
export const FADE_SCALE = 26

/** The time ticks under the drawing, in seconds from the join. */
export const FADE_TICKS = [-12, -8, -4, 0, 4, 8, 12]

/**
 * Two lanes of bars in an 800 x 240 box, the outgoing track on top, and the
 * two gain curves under them. `seconds` widens the overlap in the middle.
 * The gains are rox's equal-power pair (rox-playback/src/gain.rs): sine in,
 * cosine out, so each side sits at -3 dB where they cross.
 */
export function crossfade(seconds: number): { out: string, in: string, gainOut: string, gainIn: string, x: number, width: number } {
  const span = seconds * FADE_SCALE
  const share = (x: number): number =>
    span ? Math.min(1, Math.max(0, (x - 400 + span / 2) / span)) : Number(x >= 400)

  let outgoing = ''
  let incoming = ''

  for (let i = 0; i < BARS; i++) {
    const x = round(i / (BARS - 1) * 800)
    const t = share(x) * Math.PI / 2
    const a = 42 * LEVELS[i] * Math.cos(t)
    const b = 42 * LEVELS[BARS - 1 - i] * Math.sin(t)

    if (a > 0.3)
      outgoing += `M${x} ${round(50 - a)}v${round(2 * a)}`
    if (b > 0.3)
      incoming += `M${x} ${round(140 - b)}v${round(2 * b)}`
  }

  // The gain lane runs from y 196 (full) to 236 (silent), linear in amplitude.
  let gainOut = ''
  let gainIn = ''
  for (let x = 0; x <= 800; x += 4) {
    const t = share(x) * Math.PI / 2
    gainOut += `${x ? 'L' : 'M'}${x} ${round(236 - 40 * Math.cos(t))}`
    gainIn += `${x ? 'L' : 'M'}${x} ${round(236 - 40 * Math.sin(t))}`
  }

  return { out: outgoing, in: incoming, gainOut, gainIn, x: 400 - span / 2, width: span }
}

/** Bars of the same made-up envelope across 800 wide, centred on `middle`. */
export function envelope(middle: number, height: number): string {
  let path = ''
  for (let i = 0; i < BARS; i++) {
    const x = round(i / (BARS - 1) * 800)
    const h = height * LEVELS[(i * 7) % BARS] * Math.sin((i + 1) / (BARS + 1) * Math.PI) ** 0.25
    path += `M${x} ${round(middle - h)}v${round(2 * h)}`
  }
  return path
}
