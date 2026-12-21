import type { ScreenshotManifest } from '$data/images'
import manifest from '$data/screenshots.generated.json'
import { absolute } from '$data/site'

// Apart from images.ts because scripts/optimize-images.ts imports that at run
// time, and it writes the manifest this reads.

/** Widest webp variant for a screenshot id, as an absolute URL. */
export function shot(id: string): string {
  const entry = (manifest as ScreenshotManifest)[id]
  if (!entry)
    throw new Error(`no screenshot "${id}" in the manifest, run: npm run images`)

  const widest = entry.widths[entry.widths.length - 1]
  return absolute(`${entry.path}-${widest}.webp`)
}
