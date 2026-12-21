import path from 'node:path'
import { githubJson } from '$lib/github'
import { cached } from '$lib/server/github'

// Fetched at prerender. A push, a rox release (through repository_dispatch) and
// the daily cron in deploy.yml each rebuild it.

const API = 'https://api.github.com/repos/zealsprince/rox'
const CACHE = path.resolve('src/data/repo.generated.json')
const FALLBACK = path.resolve('src/data/repo.fallback.json')

export interface Repo {
  stars: number
}

interface ApiRepo {
  stargazers_count: number
}

function isApiRepo(value: unknown): value is ApiRepo {
  return typeof (value as ApiRepo | null)?.stargazers_count === 'number'
}

export async function loadRepo(): Promise<Repo> {
  const repo = await cached({
    name: 'repo',
    cache: CACHE,
    fallback: FALLBACK,
    fetch: async () => ({ stargazers_count: (await githubJson<ApiRepo>(API)).stargazers_count }),
    valid: isApiRepo,
  })

  return { stars: repo.stargazers_count }
}
