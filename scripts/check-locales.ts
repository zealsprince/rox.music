// Fails unless every locale carries exactly the source locale's keys and
// attributes. A hole would otherwise fall back to English silently at runtime.
//
// It also fails on a key a source file names that the source locale doesn't
// define, which would render as the raw key.
//
// Keys no source file references only warn: a key built by string concatenation
// looks unused to a grep.
//
//   npm run locales

import type { Resource } from '@fluent/syntax'
import fs from 'node:fs/promises'
import path from 'node:path'
import process from 'node:process'
import { parse } from '@fluent/syntax'
import { LOCALES, SOURCE_LOCALE } from '../src/lib/i18n/registry'

const LOCALES_DIR = path.resolve('src/locales')

// `made-languages` counts the languages in its heading and names each one in
// its body, by hand, in every catalog. Rewrite it when this number moves.
const LANGUAGES_NAMED_IN_COPY = 10
const SOURCE_DIRS = ['src/routes', 'src/components', 'src/data', 'src/lib']

/** Every message id, plus `id.attribute` for each attribute it carries. */
function inventory(resource: Resource, locale: string): Set<string> {
  const keys = new Set<string>()

  for (const entry of resource.body) {
    if (entry.type === 'Junk')
      throw new Error(`${locale}: could not parse near "${entry.content.trim().slice(0, 60)}"`)
    if (entry.type !== 'Message')
      continue

    keys.add(entry.id.name)
    for (const attribute of entry.attributes)
      keys.add(`${entry.id.name}.${attribute.id.name}`)
  }

  return keys
}

async function read(locale: string): Promise<Set<string>> {
  const file = path.join(LOCALES_DIR, locale, 'rox.ftl')
  const text = await fs.readFile(file, 'utf-8')
  return inventory(parse(text, {}), locale)
}

async function sourceText(): Promise<string> {
  const chunks: string[] = []

  async function walk(dir: string): Promise<void> {
    for (const entry of await fs.readdir(dir, { withFileTypes: true })) {
      const full = path.join(dir, entry.name)
      if (entry.isDirectory()) {
        await walk(full)
      }
      else if (/\.(?:svelte|ts)$/.test(entry.name)) {
        chunks.push(await fs.readFile(full, 'utf-8'))
      }
    }
  }

  for (const dir of SOURCE_DIRS)
    await walk(path.resolve(dir))

  return chunks.join('\n')
}

// A key written out in full: `t('key')`, `rich('key')`, `<Rich key="key">` and
// a `key: 'key'` in a data file. One built in a template literal can't be read
// from the text, so those go unchecked.
const NAMED_KEY = /(?:\b(?:t|rich)\(\s*|\bkey(?:=|:\s*))(["'])([a-z][\w.-]*)\1/g

/** The keys the source names outright that the catalog doesn't define. */
function undefinedKeys(source: string, defined: Set<string>): string[] {
  const named = new Set<string>()

  for (const match of source.matchAll(NAMED_KEY))
    named.add(match[2])

  return [...named].filter(key => !defined.has(key)).sort()
}

async function main(): Promise<void> {
  const want = await read(SOURCE_LOCALE)
  const problems: string[] = []

  for (const locale of LOCALES) {
    if (locale.id === SOURCE_LOCALE)
      continue

    const got = await read(locale.id)
    const missing = [...want].filter(key => !got.has(key))
    const extra = [...got].filter(key => !want.has(key))

    if (missing.length)
      problems.push(`${locale.id}: missing ${missing.length} (${missing.slice(0, 8).join(', ')}${missing.length > 8 ? ', ...' : ''})`)
    if (extra.length)
      problems.push(`${locale.id}: not in the source: ${extra.join(', ')}`)
  }

  if (problems.length) {
    console.error('[locales] parity failed\n')
    for (const problem of problems)
      console.error(`  ${problem}`)
    console.error('\nEvery locale carries every source key. Add the missing ones, or retire the extras from the source too.')
    process.exit(1)
  }

  if (LOCALES.length !== LANGUAGES_NAMED_IN_COPY) {
    console.error(`[locales] ${LOCALES.length} locales are registered and made-languages names ${LANGUAGES_NAMED_IN_COPY}. Rewrite it in every catalog, then update LANGUAGES_NAMED_IN_COPY.`)
    process.exit(1)
  }

  const source = await sourceText()
  const absent = undefinedKeys(source, want)

  if (absent.length) {
    console.error(`[locales] ${absent.length} key(s) named in src that ${SOURCE_LOCALE} doesn't define: ${absent.join(', ')}`)
    process.exit(1)
  }

  // A message counts as referenced if its id appears anywhere, since attributes
  // are often reached as `key.attr` from a template literal.
  const ids = new Set([...want].map(key => key.split('.')[0]))
  const unused = [...ids].filter(id => !source.includes(id))

  console.log(`[locales] ${want.size} keys, ${LOCALES.length} locales, parity holds`)
  if (unused.length)
    console.warn(`[locales] ${unused.length} key(s) nothing in src names: ${unused.join(', ')}`)
}

main().catch((error: Error) => {
  console.error(error.message)
  process.exit(1)
})
