import type { PlatformId } from './release'

export interface Bucket {
  /** A version, or a week's start date. */
  key: string
  /** ISO timestamp. */
  at: string
  byPlatform: Record<PlatformId, number>
  total: number
}

export interface PlatformDownloads {
  platform: PlatformId
  /** Summed across this strip's buckets, so it's all-time only on the release strip. */
  total: number
  /** The busiest single bucket. */
  peak: number
}

export interface Strip {
  kind: 'release' | 'week'
  /** Oldest first. */
  buckets: Bucket[]
  platforms: PlatformDownloads[]
  total: number
}

export interface Downloads {
  byRelease: Strip
  /** Null until enough weekly snapshots have accumulated to be worth drawing. */
  byWeek: Strip | null
  weekLeads: boolean
  /** True when the counts came from the checked-in fallback, not the API. */
  stale: boolean
  /** True when the weekly strip is synthetic. Dev only, never set in a build. */
  mocked: boolean
}
