// The only thing that writes src/data/downloads.history.json, the only copy of
// the download time series, since GitHub keeps no history of `download_count`.
// snapshot.yml runs it daily and commits the result. A second run on the same
// day overwrites that day's row.
//
//   npm run snapshot
//
// It also refreshes downloads.fallback.json, which the build falls back to when
// the API is down or rate-limited.

import type { History } from '../src/lib/downloads'
import fs from 'node:fs/promises'
import path from 'node:path'
import process from 'node:process'
import { countReleases, fetchReleases, snapshot } from '../src/lib/downloads'

const HISTORY = path.resolve('src/data/downloads.history.json')
const FALLBACK = path.resolve('src/data/downloads.fallback.json')

async function readHistory(): Promise<History> {
  try {
    return JSON.parse(await fs.readFile(HISTORY, 'utf-8')) as History
  }
  catch {
    return { samples: [] }
  }
}

async function main(): Promise<void> {
  const counted = countReleases(await fetchReleases(process.env.GITHUB_TOKEN))
  if (counted.length === 0)
    throw new Error('the API returned no releases, refusing to record a zero')

  // UTC, to match the workflow's cron.
  const today = new Date().toISOString().slice(0, 10)
  const sample = snapshot(counted, today)

  const history = await readHistory()
  const existing = history.samples.findIndex(s => s.date === today)
  if (existing === -1)
    history.samples.push(sample)
  else
    history.samples[existing] = sample

  history.samples.sort((a, b) => a.date.localeCompare(b.date))

  await fs.writeFile(HISTORY, `${JSON.stringify(history, null, 2)}\n`)
  await fs.writeFile(FALLBACK, `${JSON.stringify(counted, null, 2)}\n`)

  const previous = history.samples.at(-2)
  const change = previous ? sample.total - previous.total : null
  console.log(
    `[snapshot] ${today}: ${sample.total} downloads across ${counted.length} releases`
    + `${change === null ? ' (first sample)' : ` (${change >= 0 ? '+' : ''}${change})`}`,
  )
}

main().catch((error: Error) => {
  console.error(`[snapshot] ${error.message}`)
  process.exit(1)
})
