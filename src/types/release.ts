export type PlatformId = 'linux' | 'macos' | 'windows'

export interface Platform {
  id: PlatformId
  label: string
  /** The `artifact` slug rox's release workflow puts in each asset name. */
  artifact: string
  /** File extension of the archive. */
  archive: string
  /** Message keys for the archive's install lines. */
  steps: string[]
  /** Message key, rendered through `<Rich>` so it can carry a link. */
  footnote: string | null
  /** Message key for the archive's button. `.short` on the same key is its short label. */
  cta: string
  alts: Alt[]
}

/**
 * `id` is the tail of this artifact's download-count channel id (`linux-appimage`,
 * `windows-alt`), so renaming it forks a series. See src/data/channels.ts.
 */
export interface Alt {
  id: string
  suffix: string
  key: string
  steps: string[]
  lead?: boolean
}

export interface ReleaseAsset {
  platform: PlatformId
  name: string
  url: string
  size: number
}

export interface Release {
  version: string
  tag: string
  url: string
  publishedAt: string
  /** Tagged with a prerelease suffix (`v1.25.0-rc.1`) and flagged as one on GitHub. */
  prerelease: boolean
  /** One per platform: its archive. */
  assets: ReleaseAsset[]
  /** The alt artifacts a release carries, in the order PLATFORMS declares them. */
  alts: ReleaseAsset[]
  /** True when the data came from the checked-in fallback, not the API. */
  stale: boolean
}
