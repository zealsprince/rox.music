import type { EntryGenerator } from './$types'
import { LOCALE_PREFIXES } from '$lib/i18n'

// Nothing links here any more, so the crawler never finds these addresses on
// its own.
export const entries: EntryGenerator = () => [{}, ...LOCALE_PREFIXES.map(lang => ({ lang }))]
