import fs from 'node:fs/promises'
import path from 'node:path'
import process from 'node:process'

const CACHE_TTL_MS = 60 * 60 * 1000

export interface Source<T> {
  /** The tag on this source's warnings: `[release]`. */
  name: string
  /** The `*.generated.json` written after every live fetch. Gitignored. */
  cache: string
  /** The committed `*.fallback.json`, for a build with no cache and no API. */
  fallback: string
  /** Returns exactly what goes in the cache. */
  fetch: () => Promise<T>
  /** Rejects a file that parses but isn't this source's shape. */
  valid: (value: unknown) => value is T
}

/**
 * One load per source per TTL. A prerender renders every page in one process, so
 * without this each page rereads the cache, and with the API down each page
 * fetches again and logs its own warning. Expiring it keeps a long-running dev
 * server from holding the first answer forever.
 */
const LOADS = new Map<string, { at: number, load: Promise<unknown> }>()

export function cached<T>(source: Source<T>): Promise<T> {
  const held = LOADS.get(source.name)
  if (held && Date.now() - held.at < CACHE_TTL_MS)
    return held.load as Promise<T>

  const load = resolve(source)
  LOADS.set(source.name, { at: Date.now(), load })

  // A failed load isn't held, so a dev server picks up the fixed file on the
  // next request.
  load.catch(() => LOADS.delete(source.name))

  return load
}

/**
 * A fresh cache, else the API, else a stale cache, else the committed fallback.
 * The stale cache beats the fallback because it's never older than it.
 */
async function resolve<T>(source: Source<T>): Promise<T> {
  const stat = await fs.stat(source.cache).catch(() => null)

  if (stat && Date.now() - stat.mtimeMs < CACHE_TTL_MS) {
    const fresh = await readJson(source.cache, source.valid).catch(() => null)
    if (fresh !== null)
      return fresh
  }

  try {
    const live = await source.fetch()
    await fs.writeFile(source.cache, `${JSON.stringify(live, null, 2)}\n`)
    return live
  }
  catch (error) {
    const reason = (error as Error).message

    if (stat) {
      const stale = await readJson(source.cache, source.valid).catch(() => null)
      if (stale !== null) {
        const age = new Date(stat.mtimeMs).toISOString()
        console.warn(`[${source.name}] live fetch failed, using the cache from ${age}: ${reason}`)
        return stale
      }
    }

    console.warn(`[${source.name}] live fetch failed, using the committed fallback: ${reason}`)
    return await readJson(source.fallback, source.valid)
  }
}

async function readJson<T>(file: string, valid: (value: unknown) => value is T): Promise<T> {
  const name = path.relative(process.cwd(), file)
  const raw = await fs.readFile(file, 'utf-8')

  let parsed: unknown
  try {
    parsed = JSON.parse(raw)
  }
  catch (error) {
    throw new Error(`${name} is not valid JSON: ${(error as Error).message}`)
  }

  if (!valid(parsed))
    throw new Error(`${name} doesn't hold what its loader expects`)

  return parsed
}
