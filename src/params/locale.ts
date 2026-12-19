import type { ParamMatcher } from '@sveltejs/kit'
import { LOCALE_PREFIXES } from '$lib/i18n/registry'

/** Without this, `/download` would match the optional `[[lang]]` as lang=download. */
export const match: ParamMatcher = param => LOCALE_PREFIXES.includes(param)
