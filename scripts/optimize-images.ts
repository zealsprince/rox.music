// Re-encodes rox's screenshots into AVIF and WebP at several widths.
//
//   npm run images                  # reads ../rox
//   ROX_REPO=/path/to/rox npm run images
//   npm run images -- default plugins   # only these ids, the rest of the manifest kept
//
// `capture` sources are the 2x site captures from the trailer harness. They
// stay out of both repos, under ROX_CAPTURES.
//
// Output is committed, so a normal build needs neither sharp nor the rox
// checkout. A finished run also deletes encodes the manifest no longer lists.

import type { Buffer } from 'node:buffer'
import type { ScreenshotEntry, ScreenshotManifest } from '../src/data/images'
import fs from 'node:fs/promises'
import os from 'node:os'
import path from 'node:path'
import process from 'node:process'
import sharp from 'sharp'
import { SCREENSHOT_WIDTHS } from '../src/data/images'

interface Source {
  id: string
  from: string
  /** Defaults to `rox`. */
  kind?: Kind
  /** Exact widths to write, in place of the SCREENSHOT_WIDTHS ladder. */
  widths?: number[]
}

type Kind = 'rox' | 'content' | 'capture'

const ROX = process.env.ROX_REPO ?? path.resolve('../rox')
const CAPTURES = process.env.ROX_CAPTURES ?? path.join(os.homedir(), '.cache/rox-trailer/captures')
const MANIFEST = path.resolve('src/data/screenshots.generated.json')

const PLACES: Record<Kind, { in: string, out: string, url: string }> = {
  rox: { in: ROX, out: path.resolve('static/screenshots'), url: '/screenshots' },
  content: { in: path.resolve('assets/content'), out: path.resolve('static/content'), url: '/content' },
  capture: { in: path.join(CAPTURES, 'site-2x'), out: path.resolve('static/screenshots'), url: '/screenshots' },
}

const LOOKS = ['default', 'foobar', 'catrox', 'llama', 'metro', 'phosphor', 'critters', 'diffuse', 'evergreen']

// Logical 1416x876, shot at 2x.
const CAPTURE_SOURCES: Source[] = LOOKS.map(look => (
  { id: look, from: `${look}-dark.png`, kind: 'capture' as const, widths: [640, 1024, 1416, 2832] }
))

const SOURCES: Source[] = [
  { id: 'nekorox', from: 'nekorox.png', kind: 'content' },
  { id: 'alpharox', from: 'alpharox.png', kind: 'content' },
  { id: 'setup-mini-metro', from: 'setup-mini-metro.png', kind: 'content' },
  { id: 'setup-mini-llama', from: 'setup-mini-llama.png', kind: 'content' },
  // Slices cut for the inner pages.
  { id: 'setup-health-tiles', from: 'setup-health-tiles.png', kind: 'content' },
  { id: 'setup-tag-editor', from: 'setup-tag-editor.png', kind: 'content' },
  { id: 'setup-cinema-slice', from: 'setup-cinema-slice.png', kind: 'content' },
  { id: 'setup-canvas-slice', from: 'setup-canvas-slice.png', kind: 'content' },
  { id: 'plugins-shelf', from: 'plugins-shelf.png', kind: 'content' },
  ...CAPTURE_SOURCES,
]

const placeOf = (source: Source) => PLACES[source.kind ?? 'rox']

const kb = (n: number): string => `${Math.round(n / 1024)} KB`

const lightPath = (from: string): string => from.replace('_Dark', '_Light').replace('-dark.', '-light.')

/**
 * Every returned width gets written and is used verbatim in the filename, so the
 * manifest and the disk can't disagree.
 */
function targetWidths(intrinsicWidth: number, exact?: number[]): number[] {
  if (exact)
    return exact.filter(w => w <= intrinsicWidth)

  const rungs = SCREENSHOT_WIDTHS.filter(w => w < intrinsicWidth)
  return [...rungs, intrinsicWidth]
}

async function encodeVariant(
  raw: Buffer,
  intrinsicWidth: number,
  outDir: string,
  stem: string,
  exact?: number[],
): Promise<{ widths: number[], bytes: number }> {
  const widths = targetWidths(intrinsicWidth, exact)
  let bytes = 0

  for (const width of widths) {
    const resized = sharp(raw).resize({ width, withoutEnlargement: true })
    const avif = await resized.clone().avif({ quality: 55, effort: 6 }).toBuffer()
    const webp = await resized.clone().webp({ quality: 80 }).toBuffer()

    await fs.writeFile(path.join(outDir, `${stem}-${width}.avif`), avif)
    await fs.writeFile(path.join(outDir, `${stem}-${width}.webp`), webp)
    bytes += avif.length + webp.length
  }

  return { widths, bytes }
}

async function encode(
  source: Source,
): Promise<{ before: number, after: number, entry: ScreenshotEntry }> {
  const kind = source.kind ?? 'rox'
  const place = placeOf(source)
  const input = path.join(place.in, source.from)

  let raw: Buffer
  try {
    raw = await fs.readFile(input)
  }
  catch {
    throw new Error(
      kind === 'rox'
        ? `missing ${input}\nset ROX_REPO if the rox checkout is not at ${ROX}`
        : kind === 'content'
          ? `missing ${input}`
          : `missing ${input}\nset ROX_CAPTURES if the captures are not at ${CAPTURES}`,
    )
  }

  const meta = await sharp(raw).metadata()
  if (!meta.width || !meta.height)
    throw new Error(`could not read dimensions of ${input}`)

  const themed = kind !== 'content'
  const stem = themed ? `${source.id}-dark` : source.id
  const primary = await encodeVariant(raw, meta.width, place.out, stem, source.widths)

  let lightStem: string | undefined
  let lightBytes = 0
  let lightBefore = 0
  // Only a missing file means there's no light variant. A light capture that
  // fails to encode has to stop the run, or the prune would take its old files.
  const lightRaw = themed
    ? await fs.readFile(path.join(place.in, lightPath(source.from))).catch(() => null)
    : null

  if (lightRaw) {
    const lightMeta = await sharp(lightRaw).metadata()
    if (lightMeta.width !== meta.width || lightMeta.height !== meta.height) {
      // The manifest records one intrinsic size for both halves.
      console.warn(
        `[${source.id}] light variant is ${lightMeta.width}x${lightMeta.height}, `
        + `dark is ${meta.width}x${meta.height}. Shoot the pair at one window size.`,
      )
    }

    lightStem = `${source.id}-light`
    const light = await encodeVariant(lightRaw, meta.width, place.out, lightStem, source.widths)
    lightBytes = light.bytes
    lightBefore = lightRaw.length
  }

  console.log(
    `${source.id.padEnd(10)} ${meta.width}x${meta.height}  `
    + `${kb(raw.length)} -> ${kb(primary.bytes)}  [${primary.widths.join(', ')}]`
    + `${lightStem ? `  + light ${kb(lightBytes)}` : '  (no light variant)'}`,
  )

  return {
    before: raw.length + lightBefore,
    after: primary.bytes + lightBytes,
    entry: {
      width: meta.width,
      height: meta.height,
      widths: primary.widths,
      path: `${place.url}/${stem}`,
      ...(lightStem ? { lightPath: `${place.url}/${lightStem}` } : {}),
    },
  }
}

// Runs after the manifest is written, so a run that threw never gets here. The
// expected files come from the manifest, which also covers the entries a partial
// run kept. Only `<stem>-<width>.avif|webp` names go, so anything else dropped
// into the output dirs is left alone.
async function prune(manifest: ScreenshotManifest): Promise<void> {
  const expected = new Set<string>()
  for (const entry of Object.values(manifest)) {
    for (const stem of [entry.path, entry.lightPath]) {
      if (!stem)
        continue

      for (const width of entry.widths) {
        expected.add(`${stem}-${width}.avif`)
        expected.add(`${stem}-${width}.webp`)
      }
    }
  }

  const places = new Map(Object.values(PLACES).map(place => [place.out, place]))
  let removed = 0

  for (const place of places.values()) {
    for (const name of await fs.readdir(place.out)) {
      if (!/-\d+\.(?:avif|webp)$/.test(name) || expected.has(`${place.url}/${name}`))
        continue

      await fs.rm(path.join(place.out, name))
      console.log(`removed ${path.relative(process.cwd(), path.join(place.out, name))}`)
      removed++
    }
  }

  console.log(`${removed} stale file${removed === 1 ? '' : 's'} removed`)
}

async function main(): Promise<void> {
  for (const place of Object.values(PLACES))
    await fs.mkdir(place.out, { recursive: true })

  const only = process.argv.slice(2)
  const unknown = only.filter(id => !SOURCES.some(source => source.id === id))
  if (unknown.length)
    throw new Error(`no source named ${unknown.join(', ')}`)

  // A partial run keeps the other entries as they were.
  const manifest: ScreenshotManifest = only.length
    ? JSON.parse(await fs.readFile(MANIFEST, 'utf8'))
    : {}
  const picked = only.length ? SOURCES.filter(source => only.includes(source.id)) : SOURCES

  let before = 0
  let after = 0

  for (const source of picked) {
    const result = await encode(source)
    before += result.before
    after += result.after
    manifest[source.id] = result.entry
  }

  await fs.writeFile(MANIFEST, `${JSON.stringify(manifest, null, 2)}\n`)
  await prune(manifest)

  const withLight = Object.values(manifest).filter(e => e.lightPath).length
  console.log(
    `\n${kb(before)} of sources in, ${kb(after)} out across `
    + `${SCREENSHOT_WIDTHS.length} widths and 2 formats`,
  )
  console.log(`${withLight}/${Object.keys(manifest).length} have a light variant`)
  console.log(`manifest written to ${path.relative(process.cwd(), MANIFEST)}`)
}

main().catch((error: Error) => {
  console.error(error.message)
  process.exit(1)
})
