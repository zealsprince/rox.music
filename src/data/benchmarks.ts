// Every figure here comes out of the two CSV files the site also serves, so a
// chart can't say something the download doesn't.
import runsCsv from '../../static/data/rox-benchmark-runs.csv?raw'
import summaryCsv from '../../static/data/rox-benchmarks.csv?raw'

export const SYSTEMS = ['linux', 'windows'] as const
export type System = typeof SYSTEMS[number]

export const SIZES = [10000, 60000] as const
export type Size = typeof SIZES[number]

export const STORAGES = ['ssd', 'hdd'] as const
export type Storage = typeof STORAGES[number]

/** One comparison: a system, a library size and the kind of drive the library was on. */
export interface View {
  system: System
  size: Size
  storage: Storage
}

export const SYSTEM_NAMES: Record<System, string> = { linux: 'Linux', windows: 'Windows' }

/** What the static page opens on. The script moves a Linux visitor to Linux. */
export const DEFAULT_SYSTEM: System = 'windows'
export const DEFAULT_SIZE: Size = 60000
export const DEFAULT_STORAGE: Storage = 'hdd'

/** A drive's message keys: `short` for a switch, `long` for a sentence, which takes `$tracks`. */
export const DRIVES: Record<Storage, { short: string, long: string }> = {
  ssd: { short: 'benchmark-ssd', long: 'benchmark-on-ssd' },
  hdd: { short: 'benchmark-hdd', long: 'benchmark-on-hdd' },
}

export const CSV_SUMMARY = '/data/rox-benchmarks.csv'
export const CSV_RUNS = '/data/rox-benchmark-runs.csv'

export type MetricId = 'window' | 'loaded' | 'memory' | 'idle' | 'import'

export interface Metric {
  id: MetricId
  /** Message keys, written out so check-locales can grep them. */
  key: string
  /** One sentence on what was timed. */
  sub: string
  /** The paragraph that explains it on the benchmarks page. */
  why: string
  /** Systems it is shown for. Idle CPU has no comparable Windows reading. */
  systems: readonly System[]
  /** Whether it has a tile on the home page. */
  tile: boolean
}

export const METRICS: Metric[] = [
  { id: 'window', key: 'benchmark-window-up', sub: 'benchmark-window-up.sub', why: 'benchmarks-window', systems: SYSTEMS, tile: true },
  { id: 'loaded', key: 'benchmark-loaded', sub: 'benchmark-loaded.sub', why: 'benchmarks-loaded', systems: SYSTEMS, tile: true },
  { id: 'memory', key: 'benchmark-memory', sub: 'benchmark-memory.sub', why: 'benchmarks-memory', systems: SYSTEMS, tile: true },
  { id: 'idle', key: 'benchmark-idle-cpu', sub: 'benchmark-idle-cpu.sub', why: 'benchmarks-idle', systems: ['linux'], tile: false },
  { id: 'import', key: 'benchmark-import', sub: 'benchmark-import.sub', why: 'benchmarks-import', systems: SYSTEMS, tile: true },
]

export function metricsFor(system: System): Metric[] {
  return METRICS.filter(metric => metric.systems.includes(system))
}

/** A note in the CSV, as the message key that says it in every language. */
const NOTES: Record<string, string> = {
  'Left out part of the library. The missing files are m4a.': 'benchmark-note-m4a',
  'Left out part of the library.': 'benchmark-note-partial',
  'Lists some files as several entries so its track count isn\'t comparable.': 'benchmark-note-entries',
  'Showed an empty library after the import until it was restarted.': 'benchmark-note-restart',
  'The PC was doing other work during this import.': 'benchmark-note-busy',
  'Scans the library again at every start.': 'benchmark-note-rescan',
}

const LEFT_OUT = new Set(['benchmark-note-m4a', 'benchmark-note-partial'])

export interface Launch {
  windowSecs: number
  loadedSecs: number
  memoryMb: number
  idleCpu: number
}

export interface Benchmark extends View {
  player: string
  version: string | null
  /** Home page or canonical repo. Null for rox. */
  url: string | null
  self: boolean
  windowSecs: number
  loadedSecs: number
  memoryMb: number
  /** Idle CPU as a fraction of one core, so Intl can render it as a percent. */
  idleCpu: number
  importSecs: number
  importCpuSecs: number | null
  importReadGb: number | null
  tracksImported: number | null
  /** Message key, or null. */
  note: string | null
  /** Message key for something it does at every start, or null. */
  launchNote: string | null
  /** It didn't import the whole library, which flatters every other figure. */
  leftOut: boolean
  launches: Launch[]
}

function parse(csv: string): Record<string, string>[] {
  const rows: string[][] = []
  let row: string[] = []
  let cell = ''
  let quoted = false

  for (let at = 0; at < csv.length; at++) {
    const char = csv[at]

    if (quoted) {
      if (char === '"' && csv[at + 1] === '"') {
        cell += '"'
        at++
      }
      else if (char === '"') {
        quoted = false
      }
      else {
        cell += char
      }
    }
    else if (char === '"') {
      quoted = true
    }
    else if (char === ',') {
      row.push(cell)
      cell = ''
    }
    else if (char === '\n') {
      row.push(cell.replace(/\r$/, ''))
      rows.push(row)
      row = []
      cell = ''
    }
    else {
      cell += char
    }
  }

  if (cell || row.length)
    rows.push([...row, cell])

  const [head, ...body] = rows

  return body
    .filter(cells => cells.length === head.length)
    .map(cells => Object.fromEntries(head.map((name, at) => [name, cells[at]])))
}

function optional(value: string): number | null {
  return value === '' ? null : Number(value)
}

/** The CSVs name a drive the way a reader would. */
function drive(name: string): Storage {
  if (name === 'SSD')
    return 'ssd'
  if (name === 'HDD')
    return 'hdd'

  throw new Error(`benchmarks: unknown storage "${name}"`)
}

function id(system: string, size: string | number, storage: string, player: string): string {
  return `${system}/${size}/${storage}/${player}`
}

const LAUNCHES = new Map<string, Launch[]>()

for (const run of parse(runsCsv)) {
  if (run.kind !== 'launch')
    continue

  const key = id(run.system, run.library_tracks, run.storage, run.player)
  const list = LAUNCHES.get(key) ?? []

  list.push({
    windowSecs: Number(run.window_s),
    loadedSecs: Number(run.loaded_s),
    memoryMb: Number(run.memory_mb),
    idleCpu: Number(run.idle_cpu_pct) / 100,
  })
  LAUNCHES.set(key, list)
}

export const BENCHMARKS: Benchmark[] = parse(summaryCsv).map((row) => {
  const note = row.note ? NOTES[row.note] : null
  const launchNote = row.launch_note ? NOTES[row.launch_note] : null

  // A note nobody has translated would reach the page as English in ten languages.
  for (const [text, key] of [[row.note, note], [row.launch_note, launchNote]]) {
    if (text && !key)
      throw new Error(`benchmarks: no message key for the note "${text}"`)
  }

  return {
    system: row.system as System,
    size: Number(row.library_tracks) as Size,
    storage: drive(row.storage),
    player: row.player,
    version: row.version || null,
    url: row.url || null,
    self: row.player === 'rox',
    windowSecs: Number(row.window_s),
    loadedSecs: Number(row.loaded_s),
    memoryMb: Number(row.memory_mb),
    idleCpu: Number(row.idle_cpu_pct) / 100,
    importSecs: Number(row.import_s),
    importCpuSecs: optional(row.import_cpu_s),
    importReadGb: optional(row.import_read_gb),
    tracksImported: optional(row.tracks_imported),
    note: note ?? null,
    launchNote: launchNote ?? null,
    leftOut: LEFT_OUT.has(note ?? ''),
    launches: LAUNCHES.get(id(row.system, row.library_tracks, row.storage, row.player)) ?? [],
  }
})

function same(row: View, view: View): boolean {
  return row.system === view.system && row.size === view.size && row.storage === view.storage
}

const MEASURED: View[] = SYSTEMS
  .flatMap(system => SIZES.flatMap(size => STORAGES.map(storage => ({ system, size, storage }))))
  .filter(view => BENCHMARKS.some(row => same(row, view)))

/** Whether a system has each library size on both kinds of drive. */
export function bothDrives(system: System): boolean {
  return MEASURED.filter(view => view.system === system).length === SIZES.length * STORAGES.length
}

/** The small library went on the SSD first and the large one on the hard drive. */
const FIRST_DRIVE: Record<Size, Storage> = { 10000: 'ssd', 60000: 'hdd' }

/**
 * Every comparison the page shows, in the order the switches list them. A
 * system that is missing a combination has no drive switch, so it keeps one
 * drive per library size.
 */
export const VIEWS: View[] = MEASURED.filter((view) => {
  if (bothDrives(view.system))
    return true

  const options = MEASURED.filter(each => each.system === view.system && each.size === view.size)
  const kept = options.find(each => each.storage === FIRST_DRIVE[each.size]) ?? options[0]

  return kept === view
})

/** The drive switch value a view answers to, or nothing when its system has no drive switch. */
export function driveOf(view: View): Storage | undefined {
  return bothDrives(view.system) ? view.storage : undefined
}

/** A view's place in the markup: the attributes its switches look for. */
export function viewKey(view: View): string {
  return `${view.system}-${view.size}-${view.storage}`
}

/** The players of one view, rox first and the rest by name. */
export function field(view: View): Benchmark[] {
  return BENCHMARKS
    .filter(row => same(row, view))
    .sort((a, b) => Number(b.self) - Number(a.self) || a.player.localeCompare(b.player, 'en', { sensitivity: 'base' }))
}

export function value(row: Benchmark | Launch, metric: MetricId): number {
  switch (metric) {
    case 'window':
      return row.windowSecs

    case 'loaded':
      return row.loadedSecs

    case 'memory':
      return row.memoryMb

    case 'idle':
      return row.idleCpu

    case 'import':
      return (row as Benchmark).importSecs
  }
}

/** A player with the version that was measured, where one was recorded. */
export function named(row: Benchmark): string {
  return row.version ? `${row.player} ${row.version}` : row.player
}

/** Best first. Every metric here is better when it's lower. */
export function ranked(view: View, metric: MetricId): Benchmark[] {
  return field(view).sort((a, b) => value(a, metric) - value(b, metric))
}

export function place(row: Benchmark, metric: MetricId): { place: number, count: number } {
  const order = ranked(row, metric)

  return { place: order.indexOf(row) + 1, count: order.length }
}

/** A bar's length against the longest in its chart. */
export function share(row: Benchmark, metric: MetricId): number {
  const longest = Math.max(...field(row).map(each => value(each, metric)))

  return Math.max(1.5, (value(row, metric) / longest) * 100)
}

export function rox(view: View): Benchmark {
  return field(view)[0]
}

/** A figure and the unit after it, so the unit can be set lighter. */
export interface Part {
  value: string
  unit: string
}

function fixed(locale: string, amount: number, digits: number): string {
  return new Intl.NumberFormat(locale, { minimumFractionDigits: digits, maximumFractionDigits: digits }).format(amount)
}

export function count(locale: string, amount: number): string {
  return new Intl.NumberFormat(locale).format(amount)
}

/** A count the way the language shortens it: 10K, 10 mil, 1万. */
export function short(locale: string, amount: number): string {
  return new Intl.NumberFormat(locale, { notation: 'compact' }).format(amount)
}

/** Units stay literal: Intl's unit style would turn "18 s" into "18 Sek." in German. */
function clock(locale: string, secs: number): Part[] {
  if (secs < 1)
    return [{ value: fixed(locale, secs, 2), unit: 's' }]
  if (secs < 10)
    return [{ value: fixed(locale, secs, 1), unit: 's' }]
  if (secs < 59.5)
    return [{ value: fixed(locale, secs, 0), unit: 's' }]

  const whole = Math.round(secs)

  return [
    { value: fixed(locale, Math.floor(whole / 60), 0), unit: 'min' },
    { value: String(whole % 60).padStart(2, '0'), unit: 's' },
  ]
}

function percent(locale: string, fraction: number): Part[] {
  const amount = fraction * 100
  const digits = amount < 0.095 ? 2 : amount < 10 ? 1 : 0

  return [{ value: fixed(locale, amount, digits), unit: '%' }]
}

export function parts(locale: string, metric: MetricId, amount: number): Part[] {
  switch (metric) {
    case 'memory':
      return [{ value: fixed(locale, amount, 0), unit: 'MB' }]

    case 'idle':
      return percent(locale, amount)

    default:
      return clock(locale, amount)
  }
}

export function label(locale: string, metric: MetricId, amount: number): string {
  return parts(locale, metric, amount).map(part => `${part.value}${part.unit === '%' ? '' : ' '}${part.unit}`).join(' ')
}

export function secondsLabel(locale: string, secs: number): string {
  return label(locale, 'window', secs)
}

export function gigabytes(locale: string, amount: number): string {
  return `${fixed(locale, amount, 1)} GB`
}

/**
 * A tile's one big figure: a long time drops to whole minutes. `amount` and
 * `digits` are what the script counts up to.
 */
export function headline(locale: string, metric: MetricId, raw: number): Part & { amount: number, digits: number } {
  if (metric === 'memory')
    return { amount: raw, digits: 0, value: fixed(locale, raw, 0), unit: 'MB' }

  if (raw >= 59.5) {
    const minutes = Math.round(raw / 60)

    return { amount: minutes, digits: 0, value: fixed(locale, minutes, 0), unit: 'min' }
  }

  const digits = raw < 1 ? 2 : raw < 10 ? 1 : 0

  return { amount: raw, digits, value: fixed(locale, raw, digits), unit: 's' }
}
