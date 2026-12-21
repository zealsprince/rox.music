import type { Handle } from '@sveltejs/kit'
import { WORKSPACES } from '$data/workspaces'
import { localeFromPath, localeInfo } from '$lib/i18n/registry'

const LOOKS = WORKSPACES.map(workspace => workspace.id).join(' ')

/**
 * Stamps `<html lang>`, which lives in app.html outside every component. Screen
 * readers pick their voice from it. The inline script there gets the workspace
 * ids the same way. Prerender runs this hook, so both are baked in.
 */
export const handle: Handle = async ({ event, resolve }) => {
  const { htmlLang } = localeInfo(localeFromPath(event.url.pathname))
  return resolve(event, {
    transformPageChunk: ({ html }) => html.replace('%lang%', htmlLang).replace('%looks%', LOOKS),
  })
}
