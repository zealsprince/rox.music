/**
 * GitHub's `download_count` is a running total per asset with no history, so
 * anything over calendar time comes from the daily totals that
 * scripts/snapshot-downloads.ts writes to downloads.history.json, the only copy.
 *
 * Alias-free: scripts/snapshot-downloads.ts imports this under tsx, where `$lib`
 * doesn't resolve.
 */

import { CHANNELS } from '../data/channels'

const API = 'https://api.github.com/repos/zealsprince/rox/releases'
const PER_PAGE = 100
/** A runaway guard. */
const MAX_PAGES = 10

interface ApiAsset {
  name: string
  download_count: number
}

interface ApiRelease {
  tag_name: string
  published_at: string
  draft?: boolean
  assets: ApiAsset[]
}

export interface CountedRelease {
  tag: string
  publishedAt: string
  /** Keyed by channel id. A channel with no asset in this release is absent. */
  counts: Record<string, number>
}

/** One day's all-time totals, as the snapshot workflow writes them. */
export interface Sample {
  date: string
  total: number
  channels: Record<string, number>
}

export interface History {
  samples: Sample[]
}

export async function fetchReleases(token?: string): Promise<ApiRelease[]> {
  const out: ApiRelease[] = []

  for (let page = 1; page <= MAX_PAGES; page++) {
    const res = await fetch(`${API}?per_page=${PER_PAGE}&page=${page}`, {
      headers: {
        'accept': 'application/vnd.github+json',
        'user-agent': 'rox.music-build',
        ...(token ? { authorization: `Bearer ${token}` } : {}),
      },
    })
    if (!res.ok)
      throw new Error(`GitHub API returned ${res.status} ${res.statusText}`)

    const batch = await res.json() as ApiRelease[]
    out.push(...batch)
    if (batch.length < PER_PAGE)
      break
  }

  return out
}

/** Oldest first. Drafts and assets no channel claims (SHA256SUMS.txt) are dropped. */
export function countReleases(releases: ApiRelease[]): CountedRelease[] {
  return releases
    .filter(release => !release.draft)
    .map(release => ({
      tag: release.tag_name,
      publishedAt: release.published_at,
      counts: Object.fromEntries(
        CHANNELS.flatMap((channel) => {
          const asset = release.assets.find(a => a.name.endsWith(channel.suffix))
          return asset ? [[channel.id, asset.download_count] as const] : []
        }),
      ),
    }))
    .sort((a, b) => a.publishedAt.localeCompare(b.publishedAt))
}

export function snapshot(counted: CountedRelease[], date: string): Sample {
  const channels: Record<string, number> = {}
  for (const channel of CHANNELS)
    channels[channel.id] = counted.reduce((sum, r) => sum + (r.counts[channel.id] ?? 0), 0)

  return {
    date,
    total: Object.values(channels).reduce((sum, n) => sum + n, 0),
    channels,
  }
}

/** The Monday of the ISO week a date falls in, as its own YYYY-MM-DD. */
export function weekStart(date: string): string {
  const at = new Date(`${date}T00:00:00Z`)
  // getUTCDay puts Sunday at 0. Shift so Monday is 0.
  at.setUTCDate(at.getUTCDate() - ((at.getUTCDay() + 6) % 7))
  return at.toISOString().slice(0, 10)
}

export interface Week {
  /** Monday of the week, YYYY-MM-DD. */
  start: string
  /** Downloads during the week, per channel id. */
  channels: Record<string, number>
}

/**
 * A week is its last sample minus the previous week's last sample. The oldest
 * week has nothing to subtract and the current one is partial, so both are
 * dropped. A gap in the snapshots lands on the week that ends it.
 *
 * Clamped at zero, since `download_count` drops when a release is deleted or an
 * asset re-uploaded.
 */
export function weeklyBuckets(samples: Sample[], today: string): Week[] {
  // Samples arrive oldest first, so the last write per week wins.
  const lastOfWeek = new Map<string, Sample>()
  for (const sample of samples)
    lastOfWeek.set(weekStart(sample.date), sample)

  const weeks = [...lastOfWeek.entries()].sort((a, b) => a[0].localeCompare(b[0]))
  const current = weekStart(today)
  const out: Week[] = []

  for (let i = 1; i < weeks.length; i++) {
    const [start, sample] = weeks[i]
    if (start === current)
      continue

    const previous = weeks[i - 1][1]
    const channels: Record<string, number> = {}
    for (const id of new Set([...Object.keys(sample.channels), ...Object.keys(previous.channels)]))
      channels[id] = Math.max(0, (sample.channels[id] ?? 0) - (previous.channels[id] ?? 0))

    out.push({ start, channels })
  }

  return out
}
