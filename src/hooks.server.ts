import type { Handle } from '@sveltejs/kit'
import { localeFromPath, localeInfo } from '$lib/i18n/registry'

/**
 * Stamps `<html lang>`, which lives in app.html outside every component. Screen
 * readers pick their voice from it. Prerender runs this hook, so it's baked in.
 */
export const handle: Handle = async ({ event, resolve }) => {
  const { htmlLang } = localeInfo(localeFromPath(event.url.pathname))
  return resolve(event, {
    transformPageChunk: ({ html }) => html.replace('%lang%', htmlLang),
  })
}
