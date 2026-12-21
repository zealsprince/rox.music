import type { LayoutServerLoad } from './$types'
import { localeFromPath, sourcePath } from '$lib/i18n'
import { loadRelease } from '$lib/server/release'
import { loadRepo } from '$lib/server/repo'

// The locale comes off the URL, not `params.lang`: /404 has no `[[lang]]` in
// its route and still renders the header and footer.
export const load: LayoutServerLoad = async ({ url }) => {
  return {
    repo: await loadRepo(),
    release: await loadRelease(),
    locale: localeFromPath(url.pathname),
    path: pageInEveryLocale(url.pathname),
  }
}

/**
 * The path the language picker and the hreflang tags point at. /404 maps to
 * the locale's home: GitHub Pages serves one 404.html for every unmatched
 * path, so asking for /de/404 is a prerender error.
 */
function pageInEveryLocale(pathname: string): string {
  const path = sourcePath(pathname)
  return path === '/404' ? '/' : path
}
