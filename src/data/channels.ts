import type { PlatformId } from '../types/release'
import { PLATFORMS } from './platforms'

/**
 * The `id` keys a series in downloads.history.json, so it has to outlive the
 * asset name. Renaming one, `linux-alt` and `windows-alt` included, forks its series.
 *
 * Relative imports: scripts/snapshot-downloads.ts runs this under tsx, where the
 * `$` aliases don't resolve.
 */
export interface Channel {
  id: string
  platform: PlatformId
  /** Matched against the end of an asset name. */
  suffix: string
}

export const CHANNELS: Channel[] = PLATFORMS.flatMap(platform => [
  {
    id: `${platform.id}-archive`,
    platform: platform.id,
    suffix: `${platform.artifact}.${platform.archive}`,
  },
  ...platform.alts.map(alt => ({
    id: `${platform.id}-${alt.id}`,
    platform: platform.id,
    suffix: alt.suffix,
  })),
])

export const CHANNEL_IDS = CHANNELS.map(channel => channel.id)

export function channelsFor(platform: PlatformId): Channel[] {
  return CHANNELS.filter(channel => channel.platform === platform)
}
