export type PlatformId = 'linux' | 'macos' | 'windows'

/** As rox's artifact slugs spell it. */
export type Arch = 'x86_64' | 'aarch64'

export interface Platform {
  id: PlatformId
  label: string
  /** The `artifact` slug rox's release workflow puts in each asset name. */
  artifact: string
  /** What the archive, and every alt that doesn't say otherwise, runs on. */
  arch: Arch
  /** File extension of the archive. */
  archive: string
  /** Message keys for the archive's install lines. */
  steps: string[]
  /** Message key, rendered through `<Rich>` so it can carry a link. */
  footnote: string | null
  /** Message key for the archive's button. `.short` on the same key is its short label. */
  cta: string
  alts: Alt[]
  /** Message key for the line under the ARM builds, on a platform that has them beside x86_64. */
  arm?: string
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
  arch?: Arch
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
  /** One per platform: its archive. */
  assets: ReleaseAsset[]
  /** The alt artifacts a release carries, in the order PLATFORMS declares them. */
  alts: ReleaseAsset[]
}
