// The math behind the Sound section's drawings, shared by the server render
// and home.js. Every rule here follows rox-playback. The example numbers are
// made up and say so on the page.

// ── Spatial ──

const RATE = 48000

// Three parts of an example mix: one hard left, one hard right, one centred.
const PARTS = [
  { hz: 196, phase: 0, left: 0.42, right: 0 },
  { hz: 247, phase: 1, left: 0, right: 0.38 },
  { hz: 392, phase: 0.4, left: 0.3, right: 0.3 },
]

const WARMUP = 600
const DRAWN = 1800

/**
 * The example mix through rox's built-in crossfeed and width
 * (`SpatialProcessor` in rox-playback/src/convolver.rs): the other side
 * delayed 0.26 ms, low-passed at 700 Hz and added at `crossfeed * 0.45`, then
 * mid and side with the side scaled by `width`. Returns a phase scope trace in
 * a 300 x 300 box, mono pointing up, and the left/right correlation.
 */
export function spatial(crossfeed: number, width: number): { path: string, correlation: number } {
  const delay = Math.round(0.00026 * RATE)
  const rc = 1 / (2 * Math.PI * 700)
  const alpha = (1 / RATE) / (rc + 1 / RATE)
  const lineL: number[] = Array.from({ length: delay }, () => 0)
  const lineR: number[] = Array.from({ length: delay }, () => 0)
  let lowL = 0
  let lowR = 0
  let path = ''
  let lr = 0
  let ll = 0
  let rr = 0

  for (let n = 0; n < WARMUP + DRAWN; n++) {
    const t = n / RATE
    let l = 0
    let r = 0
    for (const part of PARTS) {
      const s = Math.sin(2 * Math.PI * part.hz * t + part.phase)
      l += part.left * s
      r += part.right * s
    }

    if (crossfeed > 0.001) {
      lineL.push(l)
      lineR.push(r)
      lowL += alpha * ((lineL.shift() ?? 0) - lowL)
      lowR += alpha * ((lineR.shift() ?? 0) - lowR)

      const cross = crossfeed * 0.45
      const norm = 1 / (1 + cross * 0.7)
      ;[l, r] = [(l + cross * lowR) * norm, (r + cross * lowL) * norm]
    }

    const mid = 0.5 * (l + r)
    const side = 0.5 * (l - r) * width
    l = mid + side
    r = mid - side

    if (n < WARMUP)
      continue

    lr += l * r
    ll += l * l
    rr += r * r

    const x = Math.max(8, Math.min(292, 150 + (r - l) / Math.SQRT2 * 118))
    const y = Math.max(8, Math.min(292, 150 - (l + r) / Math.SQRT2 * 118))
    path += `${n === WARMUP ? 'M' : 'L'}${x.toFixed(1)} ${y.toFixed(1)}`
  }

  const correlation = ll && rr ? lr / Math.sqrt(ll * rr) : 1
  return { path, correlation }
}

// ── ReplayGain ──

/** ReplayGain's reference, the level rox's own measurement aims for. */
export const REFERENCE_LUFS = -18

/** Four example tracks: loudness in LUFS, sample peak in dBFS. The first two share an album. */
export const TRACKS = [
  { lufs: -23, peak: -7.2, album: true },
  { lufs: -11, peak: -0.3, album: true },
  { lufs: -8.5, peak: -0.1, album: false },
  { lufs: -19.5, peak: -3, album: false },
]

/** The album the first two come from, measured as a whole. */
export const ALBUM_LUFS = -13

export type GainMode = 'off' | 'track' | 'album'

/**
 * The gain rox applies, after `GainRule::factor` in rox-playback/src/gain.rs:
 * the tagged gain plus the preamp, held so the tagged peak never passes full
 * scale. A track with no album gain falls back to its own in Album mode.
 */
export function leveled(track: typeof TRACKS[number], mode: GainMode, preamp: number): { gain: number, capped: boolean } {
  if (mode === 'off')
    return { gain: 0, capped: false }

  const tagged = REFERENCE_LUFS - (mode === 'album' && track.album ? ALBUM_LUFS : track.lufs)
  const wanted = tagged + preamp
  const ceiling = -track.peak

  return wanted > ceiling ? { gain: ceiling, capped: true } : { gain: wanted, capped: false }
}

/** Where a level sits on the meters' -30 to 0 scale, in percent. */
export const meter = (db: number): number => Math.min(100, Math.max(0, (db + 30) / 30 * 100))

export const signed = (db: number): string => `${db > 0 ? '+' : ''}${db.toFixed(1)}`

// ── Output ──

/** The rate the desktop mixer runs at in the example. */
export const MIXER_RATE = 48000

export type OutputMode = 'shared' | 'exclusive'

/**
 * What the device runs at. Shared takes the mixer's rate. Exclusive follows
 * the file unless a rate is pinned, and the Sample Rate picker only applies
 * there, as in rox's settings.
 */
export function negotiate(file: number, mode: OutputMode, pinned: number | null): { device: number, resampling: boolean } {
  const device = mode === 'shared' ? MIXER_RATE : pinned ?? file
  return { device, resampling: device !== file }
}

// ── A-B repeat ──

/** The example track's length in seconds. */
export const TRACK_SECONDS = 252

/** rox-playback's `AB_MIN_SECS`: B must land at least this far after A. */
export const AB_MIN = 0.25

export function clock(seconds: number): string {
  const minutes = Math.floor(seconds / 60)
  const rest = seconds - minutes * 60
  return `${minutes}:${rest.toFixed(2).padStart(5, '0')}`
}
