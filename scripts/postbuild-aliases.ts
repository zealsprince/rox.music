// `trailingSlash: 'never'` writes build/download.html. GitHub Pages serves that
// for /download, but /download/ looks only for download/index.html and Pages
// can't redirect. So every page is also copied to <name>/index.html.

import fs from 'node:fs/promises'
import path from 'node:path'
import process from 'node:process'

const BUILD = path.resolve('build')

// 404.html is what Pages serves for unmatched paths.
const SKIP = new Set(['index.html', '404.html'])

async function alias(dir: string): Promise<number> {
  const entries = await fs.readdir(dir, { withFileTypes: true })
  let count = 0

  for (const entry of entries) {
    if (entry.isDirectory()) {
      count += await alias(path.join(dir, entry.name))
      continue
    }
    if (!entry.name.endsWith('.html') || SKIP.has(entry.name))
      continue

    const name = entry.name.slice(0, -'.html'.length)
    const target = path.join(dir, name)
    await fs.mkdir(target, { recursive: true })
    await fs.copyFile(path.join(dir, entry.name), path.join(target, 'index.html'))
    console.log(`[aliases] ${path.relative(BUILD, target)}/ -> index.html`)
    count += 1
  }

  return count
}

async function main(): Promise<void> {
  try {
    await fs.access(BUILD)
  }
  catch {
    throw new Error(`no build directory at ${BUILD}, run the build first`)
  }

  const count = await alias(BUILD)
  if (count === 0) {
    console.warn('[aliases] no pages found to alias')
    return
  }

  console.log(`[aliases] ${count} page(s) now answer with and without a trailing slash`)
}

main().catch((error: Error) => {
  console.error(error.message)
  process.exit(1)
})
