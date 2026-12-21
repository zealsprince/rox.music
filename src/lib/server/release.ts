import type { Platform, Release, ReleaseAsset } from '$types/release'
import path from 'node:path'
import { PLATFORMS } from '$data/platforms'
import { githubJson } from '$lib/github'
import { cached } from '$lib/server/github'
import { compareVersions, isPrerelease } from '$lib/version'

// rox's release workflow sends this repo a repository_dispatch on publish, which
// rebuilds the site. The checked-in fallback keeps a GitHub outage or rate limit
// from failing the build.
//
// The listing, because the `latest` endpoint hides prereleases. GitHub lists
// newest first by creation, so the stable and the candidate fit in one page of ten.

const API = 'https://api.github.com/repos/zealsprince/rox/releases?per_page=10'
const CACHE = path.resolve('src/data/release.generated.json')
const FALLBACK = path.resolve('src/data/release.fallback.json')

interface ApiAsset {
  name: string
  browser_download_url: string
  size: number
}

interface ApiRelease {
  tag_name: string
  html_url: string
  published_at: string
  draft?: boolean
  prerelease?: boolean
  assets: ApiAsset[]
}

/** The stable build, and a candidate if one is ahead of it. */
export interface Releases {
  stable: Release
  candidate: Release | null
}

/**
 * Matched on suffix, since the AppImage carries the same slug as the tarball. An
 * artifact with no matching asset is dropped.
 */
function bySuffix(api: ApiAsset[], platform: Platform, suffix: string): ReleaseAsset[] {
  const match = api.find(a => a.name.endsWith(suffix))
  if (!match)
    return []
  return [{
    platform: platform.id,
    name: match.name,
    url: match.browser_download_url,
    size: match.size,
  }]
}

/** GitHub's prerelease flag and the tag's suffix both count. */
function candidate(api: ApiRelease): boolean {
  return api.prerelease === true || isPrerelease(api.tag_name)
}

function normalize(api: ApiRelease): Release {
  return {
    version: api.tag_name.replace(/^v/, ''),
    tag: api.tag_name,
    url: api.html_url,
    publishedAt: api.published_at,
    assets: PLATFORMS.flatMap(p =>
      bySuffix(api.assets, p, `${p.artifact}.${p.archive}`)),
    alts: PLATFORMS.flatMap(p =>
      p.alts.flatMap(alt => bySuffix(api.assets, p, alt.suffix))),
  }
}

/** Drafts are skipped, and a candidate only counts when it's ahead of the stable build. */
function pick(listed: ApiRelease[]): Releases {
  const published = listed.filter(release => !release.draft)
  const newest = (releases: ApiRelease[]): ApiRelease | undefined =>
    releases.reduce<ApiRelease | undefined>((best, release) =>
      !best || compareVersions(release.tag_name, best.tag_name) > 0 ? release : best, undefined)

  const stable = newest(published.filter(release => !candidate(release)))
  if (!stable)
    throw new Error('no published release')
  const ahead = newest(published.filter(release =>
    candidate(release) && compareVersions(release.tag_name, stable.tag_name) > 0))

  return {
    stable: normalize(stable),
    candidate: ahead ? normalize(ahead) : null,
  }
}

export async function loadReleases(): Promise<Releases> {
  return pick(await cached({
    name: 'release',
    cache: CACHE,
    fallback: FALLBACK,
    fetch: () => githubJson<ApiRelease[]>(API),
    valid: (value): value is ApiRelease[] => Array.isArray(value),
  }))
}

export async function loadRelease(): Promise<Release> {
  return (await loadReleases()).stable
}
