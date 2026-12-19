import type { ScreenshotManifest } from '$data/images'
import type { RequestHandler } from './$types'
import { HUB, SIDE_PAGES } from '$data/pages'
import manifest from '$data/screenshots.generated.json'
import { SITE } from '$data/site'
import { alternates, SOURCE_LOCALE } from '$lib/i18n'
import { loadRelease } from '$lib/server/release'

export const prerender = true

// Widest webp variant for a screenshot id, as an absolute URL.
function shot(id: string): string {
  const entry = (manifest as ScreenshotManifest)[id]
  if (!entry)
    throw new Error(`no screenshot "${id}" in the manifest, run: npm run images`)
  const widest = entry.widths[entry.widths.length - 1]
  return new URL(`${entry.path}-${widest}.webp`, SITE.origin).href
}

// Paths carry no trailing slash, matching `trailingSlash: 'never'` and the
// canonical tags.
const PATHS = [
  { path: '/', priority: '1.0', changefreq: 'monthly', images: ['default', 'foobar', 'plugins'] },
  { path: '/download', priority: '0.9', changefreq: 'weekly', images: [] },
  { path: HUB.path, priority: '0.4', changefreq: 'monthly', images: [] },
  ...SIDE_PAGES.map(item => ({
    path: item.path,
    priority: '0.6',
    changefreq: 'monthly',
    images: item.image ? [item.image] : [],
  })),
]

export const GET: RequestHandler = async () => {
  const release = await loadRelease()
  const lastmod = release.publishedAt.slice(0, 10)

  // Every entry carries the full alternate set, itself included: Google drops a
  // hreflang cluster whose pages don't all list each other.
  const urls = PATHS.flatMap(({ path, priority, changefreq, images }) => {
    const languages = alternates(path, SITE.origin)
    const links = [
      ...languages.map(({ locale, url }) =>
        `\n    <xhtml:link rel="alternate" hreflang="${locale.htmlLang}" href="${url}"/>`),
      `\n    <xhtml:link rel="alternate" hreflang="x-default" href="${
        languages.find(entry => entry.locale.id === SOURCE_LOCALE)!.url
      }"/>`,
    ].join('')

    // Google dropped image:caption and image:title in 2022 and reads only the loc.
    const imageTags = images
      .map(id => `\n    <image:image><image:loc>${shot(id)}</image:loc></image:image>`)
      .join('')

    return languages.map(({ locale, url }) => `  <url>
    <loc>${url}</loc>
    <lastmod>${lastmod}</lastmod>
    <changefreq>${changefreq}</changefreq>
    <priority>${locale.id === SOURCE_LOCALE ? priority : bumpDown(priority)}</priority>${links}${imageTags}
  </url>`)
  }).join('\n')

  const body = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"
        xmlns:image="http://www.google.com/schemas/sitemap-image/1.1"
        xmlns:xhtml="http://www.w3.org/1999/xhtml">
${urls}
</urlset>
`

  return new Response(body, {
    headers: { 'content-type': 'application/xml' },
  })
}

function bumpDown(priority: string): string {
  return Math.max(0.1, Number(priority) - 0.1).toFixed(1)
}
