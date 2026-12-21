/**
 * Alias-free: src/lib/downloads.ts imports this, and scripts/snapshot-downloads.ts
 * imports that under tsx, where `$lib` doesn't resolve.
 */

import process from 'node:process'

// Without it a connection that never answers waits out undici's five-minute
// header and body timeouts, and the build waits with it.
const TIMEOUT_MS = 15_000

export async function githubJson<T>(url: string, token = process.env.GITHUB_TOKEN): Promise<T> {
  const res = await fetch(url, {
    headers: {
      'accept': 'application/vnd.github+json',
      'user-agent': 'rox.music-build',
      ...(token ? { authorization: `Bearer ${token}` } : {}),
    },
    signal: AbortSignal.timeout(TIMEOUT_MS),
  })
  if (!res.ok)
    throw new Error(`GitHub API returned ${res.status} ${res.statusText}`)

  return await res.json() as T
}
