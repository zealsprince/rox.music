// The station behind the Radio tab's figure, shared by the server render and
// home.js. The rules follow rox: the buffer's length, where the playhead can
// go, which songs capture keeps. The songs themselves are made up: lengths and
// shapes, no names.

// DEFAULT_LIVE_BUFFER_SECS in rox-core/src/settings.rs.
export const BUFFER_SECS = 900

// Capture's MIN_SECS in rox-services/src/capture.rs: anything shorter between
// two titles isn't a song.
const MIN_SONG_SECS = 30

// The window is drawn as this many bars, whatever the frame's width, so the
// still and the live drawing line up.
export const BARS = 120
const BAR_SECS = BUFFER_SECS / BARS

// Where the first frame sits: ten minutes after tuning in, the playhead at the
// start of the song before the one on air.
export const START_SECS = 600

// The drawing runs fifteen times faster than a station does, so a song
// arrives every quarter minute or so.
export const SPEED = 15

// The tape's rows, as shares of its height: song plates start at PLATE, the
// waveform centres on MID and spans REACH at its loudest.
export const PLATE = 0.14
export const MID = 0.57
export const REACH = 0.66

export interface Song {
  start: number
  len: number
  seed: number
}

// A small seeded generator, so the server and the page draw the same station.
function random(seed: number): () => number {
  let a = seed >>> 0
  return () => {
    a = (a + 0x6D2B79F5) >>> 0
    let t = a
    t = Math.imul(t ^ (t >>> 15), t | 1)
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61)
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296
  }
}

function hash(n: number): number {
  const x = Math.sin(n * 127.1 + 311.7) * 43758.5453
  return x - Math.floor(x)
}

/**
 * The station's songs in order. The first began before rox tuned in at 0, so
 * capture never keeps it: rox joined it partway.
 */
export class Station {
  songs: Song[] = []
  private next = random(7)

  constructor() {
    this.push(-95, 235)
  }

  private push(start: number, len: number): void {
    this.songs.push({ start, len, seed: Math.floor(this.next() * 1e6) })
  }

  /** Makes sure the list reaches past `t`, and forgets what fell out of the buffer long ago. */
  reach(t: number): void {
    let last = this.songs[this.songs.length - 1]
    while (last.start + last.len <= t) {
      this.push(last.start + last.len, Math.round(150 + this.next() * 190))
      last = this.songs[this.songs.length - 1]
    }

    while (this.songs.length > 2 && this.songs[1].start + this.songs[1].len < t - BUFFER_SECS * 2)
      this.songs.shift()
  }

  at(time: number): Song | undefined {
    return this.songs.find(song => time >= song.start && time < song.start + song.len)
  }
}

/** Whether capture writes this song out once its end has arrived. */
export function kept(song: Song): boolean {
  return song.start >= 0 && song.len >= MIN_SONG_SECS && song.len <= BUFFER_SECS
}

/** rox's fmt_time: minutes, then seconds padded to two. */
export function clock(secs: number): string {
  const whole = Math.max(0, Math.floor(secs))
  return `${Math.floor(whole / 60)}:${String(whole % 60).padStart(2, '0')}`
}

// A song's loudness over its length: a lift in, a body with one swell, a
// fall away. Drawn, not measured.
function envelope(song: Song, at: number): number {
  const p = (at - song.start) / song.len
  const swell = 0.3 + 0.5 * hash(song.seed)
  const rise = Math.min(1, p / 0.09)
  const fall = Math.min(1, (1 - p) / 0.12)
  const body = 0.62 + 0.3 * Math.exp(-((p - swell) ** 2) / 0.03)
  return Math.max(0, Math.min(rise, fall)) * body
}

export interface Bar {
  x: number
  h: number
  ahead: boolean
  song: number
}

export interface Picture {
  bars: Bar[]
  // Each song mark's place, as a share of the window.
  marks: { x: number, start: number }[]
  // Where the tape starts. Left of it the buffer hasn't filled yet.
  lead: number
  head: number
  // Lengths under the songs that have fully arrived and have room for one.
  lengths: { x: number, text: string }[]
  // Each song's stretch of the window, and whether the playhead is in it.
  spans: { x0: number, x1: number, on: boolean }[]
}

/** Where a moment of the stream sits in the window, from 0 at the oldest to 1 at live. */
export const place = (t: number, time: number): number => (time - (t - BUFFER_SECS)) / BUFFER_SECS

/** The window at stream time `t`, with the playhead at `head`. */
export function picture(station: Station, t: number, head: number): Picture {
  const bars: Bar[] = []
  const from = Math.floor((t - BUFFER_SECS) / BAR_SECS)
  const to = Math.floor(t / BAR_SECS)

  for (let k = Math.max(from, 0); k <= to; k++) {
    const begin = k * BAR_SECS
    const end = begin + BAR_SECS
    const mid = Math.min(begin + BAR_SECS / 2, t)
    const song = station.at(mid)
    if (!song)
      continue

    // A bar a boundary runs through is left out, which opens the gap between
    // two songs.
    const cut = station.songs.some(s => s.start > begin && s.start < end && s.start > 0)
    if (cut)
      continue

    // The newest bar grows in as its seconds arrive.
    const grown = Math.min(1, (t - begin) / BAR_SECS)
    const level = envelope(song, mid) * (0.55 + 0.45 * hash(k + song.seed))
    bars.push({ x: place(t, begin), h: Math.max(0.06, level) * grown, ahead: mid > head, song: song.seed })
  }

  const marks = station.songs
    .filter(song => song.start > 0 && song.start <= t && song.start >= t - BUFFER_SECS)
    .map(song => ({ x: place(t, song.start), start: song.start }))

  const lengths = station.songs
    .filter(song => song.start >= 0 && song.start >= t - BUFFER_SECS && song.start + song.len <= t)
    .map(song => ({ x: place(t, song.start + song.len / 2), text: clock(song.len) }))

  const lead = Math.max(0, place(t, 0))
  const spans = station.songs
    .filter(song => song.start + song.len > t - BUFFER_SECS && song.start <= t)
    .map(song => ({
      x0: Math.max(lead, place(t, song.start)),
      x1: Math.min(1, place(t, song.start + song.len)),
      on: head >= song.start && head < song.start + song.len,
    }))

  return { bars, marks, lead, head: place(t, head), lengths, spans }
}

/** The songs written out by stream time `t`, newest first. */
export function captured(station: Station, t: number): Song[] {
  return station.songs.filter(song => kept(song) && song.start + song.len <= t).reverse()
}

/** The first frame's station, already reaching past START_SECS. */
export function opening(): { station: Station, head: number } {
  const station = new Station()
  station.reach(START_SECS)
  const onAir = station.at(START_SECS)
  const before = station.songs[station.songs.indexOf(onAir!) - 1]
  return { station, head: before?.start ?? START_SECS }
}
