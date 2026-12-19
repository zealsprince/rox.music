export interface Benchmark {
  player: string
  /** Home page or canonical repo. Null for rox. */
  url: string | null
  /** Seconds to a visible window, or null where the run never produced one. */
  windowUpSecs: number | null
  /** Seconds to a settled CPU, or null where it never settled. */
  loadedSecs: number | null
  /** PSS across the full process tree, in MB. */
  memoryMb: number
  /** Idle CPU as a fraction, so Intl can render it as a percent per locale. */
  idleCpu: number
  self: boolean
}

// Same machine, same 50k-track library, one harness. Mirrors the benchmark table
// in rox's README.
export const BENCHMARKS: Benchmark[] = [
  { player: 'rox', url: null, windowUpSecs: 0.3, loadedSecs: 2.3, memoryMb: 180, idleCpu: 0.005, self: true },
  { player: 'Elisa', url: 'https://invent.kde.org/multimedia/elisa', windowUpSecs: 0.7, loadedSecs: null, memoryMb: 206, idleCpu: 0.74, self: false },
  { player: 'fooyin', url: 'https://github.com/fooyin/fooyin', windowUpSecs: 0.3, loadedSecs: 18, memoryMb: 364, idleCpu: 0, self: false },
  { player: 'Quod Libet', url: 'https://github.com/quodlibet/quodlibet', windowUpSecs: null, loadedSecs: 19, memoryMb: 384, idleCpu: 0.002, self: false },
  { player: 'Strawberry', url: 'https://www.strawberrymusicplayer.org/', windowUpSecs: 0.3, loadedSecs: 32, memoryMb: 434, idleCpu: 0.008, self: false },
  { player: 'Museeks', url: 'https://github.com/martpie/museeks', windowUpSecs: null, loadedSecs: 3, memoryMb: 436, idleCpu: 0, self: false },
  { player: 'Tauon', url: 'https://tauonmusicbox.rocks/', windowUpSecs: 8.7, loadedSecs: 12, memoryMb: 2800, idleCpu: 0, self: false },
]

/** DeaDBeeF has no row: its MP3 parser segfaults partway through importing this library. */
export const BENCHMARK_FOOTNOTE_URL = 'https://github.com/DeaDBeeF-Player/deadbeef'

const MAX_MEMORY = Math.max(...BENCHMARKS.map(b => b.memoryMb))
const MAX_LOADED = Math.max(...BENCHMARKS.map(b => b.loadedSecs ?? 0))

export function memoryPct(row: Benchmark): number {
  return Math.max(1.5, (row.memoryMb / MAX_MEMORY) * 100)
}

export function loadedPct(row: Benchmark): number {
  if (row.loadedSecs === null)
    return 100
  return Math.max(1.5, (row.loadedSecs / MAX_LOADED) * 100)
}

/** Units stay literal: Intl's unit style would turn "18 s" into "18 Sek." in German. */
function decimal(locale: string, value: number): string {
  return new Intl.NumberFormat(locale, { maximumFractionDigits: 1 }).format(value)
}

export function secondsLabel(locale: string, secs: number): string {
  return `${decimal(locale, secs)} s`
}

export function memoryLabel(locale: string, row: Benchmark): string {
  return row.memoryMb >= 1000
    ? `${decimal(locale, row.memoryMb / 1000)} GB`
    : `${decimal(locale, row.memoryMb)} MB`
}

export function cpuLabel(locale: string, row: Benchmark): string {
  return new Intl.NumberFormat(locale, {
    style: 'percent',
    maximumFractionDigits: 1,
  }).format(row.idleCpu)
}
