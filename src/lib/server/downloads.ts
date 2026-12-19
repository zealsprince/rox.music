import type { CountedRelease, History, Sample } from '$lib/downloads'
import type { Bucket, Downloads, PlatformDownloads, Strip } from '$types/downloads'
import fs from 'node:fs/promises'
import path from 'node:path'
import process from 'node:process'
import { dev } from '$app/environment'
import { channelsFor } from '$data/channels'
import { PLATFORMS } from '$data/platforms'
import { countReleases, fetchReleases, weeklyBuckets } from '$lib/downloads'
import { mockHistory, mockWeeks } from '$lib/server/mock-history'

const CACHE = path.resolve('src/data/downloads.generated.json')
const FALLBACK = path.resolve('src/data/downloads.fallback.json')
const HISTORY = path.resolve('src/data/downloads.history.json')
const CACHE_TTL_MS = 60 * 60 * 1000

const MIN_WEEKS_VISIBLE = 4

const MIN_WEEKS_DEFAULT = 26

async function readCache(): Promise<CountedRelease[] | null> {
  try {
    const stat = await fs.stat(CACHE)
    if (Date.now() - stat.mtimeMs > CACHE_TTL_MS)
      return null
    return JSON.parse(await fs.readFile(CACHE, 'utf-8')) as CountedRelease[]
  }
  catch {
    return null
  }
}

async function counts(): Promise<{ releases: CountedRelease[], stale: boolean }> {
  const cached = await readCache()
  if (cached)
    return { releases: cached, stale: false }

  try {
    const counted = countReleases(await fetchReleases(process.env.GITHUB_TOKEN))
    await fs.writeFile(CACHE, `${JSON.stringify(counted, null, 2)}\n`)
    return { releases: counted, stale: false }
  }
  catch (error) {
    console.warn(`[downloads] live fetch failed, falling back: ${(error as Error).message}`)
    const raw = await fs.readFile(FALLBACK, 'utf-8')
    return { releases: JSON.parse(raw) as CountedRelease[], stale: true }
  }
}

/**
 * The mock is gated on `dev` as well as on the variable, so a build with
 * ROX_MOCK_HISTORY set still reads the real file.
 */
async function history(today: string): Promise<{ samples: Sample[], mocked: boolean }> {
  const switched = process.env.ROX_MOCK_HISTORY
  if (dev && switched) {
    const weeks = mockWeeks(switched)
    console.warn(`[downloads] ROX_MOCK_HISTORY is on, inventing ${weeks} weeks`)
    return { samples: mockHistory(today, weeks), mocked: true }
  }

  try {
    const parsed = JSON.parse(await fs.readFile(HISTORY, 'utf-8')) as History
    return { samples: parsed.samples, mocked: false }
  }
  catch {
    // No history file before the first snapshot.
    return { samples: [], mocked: false }
  }
}

const IDS_BY_PLATFORM = new Map(
  PLATFORMS.map(platform => [
    platform.id,
    channelsFor(platform.id).map(channel => channel.id),
  ]),
)

function forPlatform(counts: Record<string, number>, platform: string): number {
  return (IDS_BY_PLATFORM.get(platform as never) ?? [])
    .reduce((sum, id) => sum + (counts[id] ?? 0), 0)
}

function strip(kind: Strip['kind'], buckets: Bucket[]): Strip {
  const platforms: PlatformDownloads[] = PLATFORMS.map(platform => ({
    platform: platform.id,
    total: buckets.reduce((sum, b) => sum + b.byPlatform[platform.id], 0),
    // Floored at 1 so a platform with no downloads yet doesn't divide by zero.
    peak: Math.max(1, ...buckets.map(b => b.byPlatform[platform.id])),
  }))

  return {
    kind,
    buckets,
    platforms,
    total: buckets.reduce((sum, b) => sum + b.total, 0),
  }
}

function split(counts: Record<string, number>): Pick<Bucket, 'byPlatform' | 'total'> {
  const byPlatform = Object.fromEntries(
    PLATFORMS.map(platform => [platform.id, forPlatform(counts, platform.id)]),
  ) as Bucket['byPlatform']

  return {
    byPlatform,
    total: Object.values(byPlatform).reduce((sum, n) => sum + n, 0),
  }
}

export async function loadDownloads(): Promise<Downloads> {
  const today = new Date().toISOString().slice(0, 10)
  const { releases: counted, stale } = await counts()
  const { samples, mocked } = await history(today)

  const byRelease = strip('release', counted.map(release => ({
    key: release.tag.replace(/^v/, ''),
    at: release.publishedAt,
    ...split(release.counts),
  })))

  const weeks = weeklyBuckets(samples, today)
  const byWeek = weeks.length < MIN_WEEKS_VISIBLE
    ? null
    : strip('week', weeks.map(week => ({
        key: week.start,
        at: `${week.start}T00:00:00Z`,
        ...split(week.channels),
      })))

  return {
    byRelease,
    byWeek,
    weekLeads: weeks.length >= MIN_WEEKS_DEFAULT,
    stale,
    mocked,
  }
}
