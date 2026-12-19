/**
 * Mirrors `LOCALES` in rox's crates/rox-i18n/src/lib.rs, source locale included.
 *
 * No imports: scripts/check-locales.ts reads this under tsx, so anything needing
 * `?raw` or `$app/*` goes in index.ts.
 */

export interface LocaleInfo {
  /** Catalog id, and the folder under src/locales. Matches rox's registry. */
  id: string
  /** URL segment. Empty for the source locale, which lives at the site root. */
  prefix: string
  flag: string
  native: string
  /** `<html lang>` and `hreflang`. */
  htmlLang: string
  /** og:locale, which wants the underscored form. */
  og: string
}

/** The locale every key exists in and the end of every fallback chain. */
export const SOURCE_LOCALE = 'en-CA'

/** Registry order is picker order. */
export const LOCALES: LocaleInfo[] = [
  { id: 'en-CA', prefix: '', flag: '🇨🇦', native: 'English', htmlLang: 'en', og: 'en_CA' },
  { id: 'de', prefix: 'de', flag: '🇩🇪', native: 'Deutsch', htmlLang: 'de', og: 'de_DE' },
  { id: 'fr', prefix: 'fr', flag: '🇫🇷', native: 'Français', htmlLang: 'fr', og: 'fr_FR' },
  { id: 'it', prefix: 'it', flag: '🇮🇹', native: 'Italiano', htmlLang: 'it', og: 'it_IT' },
  { id: 'es', prefix: 'es', flag: '🇪🇸', native: 'Español', htmlLang: 'es', og: 'es_ES' },
  { id: 'pt-BR', prefix: 'pt-br', flag: '🇧🇷', native: 'Português', htmlLang: 'pt-BR', og: 'pt_BR' },
  { id: 'ru', prefix: 'ru', flag: '🇷🇺', native: 'Русский', htmlLang: 'ru', og: 'ru_RU' },
  { id: 'uk', prefix: 'uk', flag: '🇺🇦', native: 'Українська', htmlLang: 'uk', og: 'uk_UA' },
  { id: 'ja', prefix: 'ja', flag: '🇯🇵', native: '日本語', htmlLang: 'ja', og: 'ja_JP' },
  { id: 'zh-Hans', prefix: 'zh-hans', flag: '🇨🇳', native: '简体中文', htmlLang: 'zh-Hans', og: 'zh_CN' },
]

export const LOCALE_IDS: string[] = LOCALES.map(locale => locale.id)

/** The URL segments that mean "this is a translated page", source locale aside. */
export const LOCALE_PREFIXES: string[] = LOCALES
  .map(locale => locale.prefix)
  .filter(prefix => prefix !== '')

export function localeInfo(id: string): LocaleInfo {
  const found = LOCALES.find(locale => locale.id === id)
  if (!found)
    throw new Error(`no locale "${id}" in the registry`)
  return found
}

/** Works before SvelteKit has matched a route, which hooks.server.ts relies on. */
export function localeFromPath(pathname: string): string {
  const first = pathname.split('/').filter(Boolean)[0]
  const match = LOCALES.find(locale => locale.prefix !== '' && locale.prefix === first)
  return match ? match.id : SOURCE_LOCALE
}

/** The root comes out as `/de`, not `/de/`, to match `trailingSlash: 'never'`. */
export function localePath(locale: string, path: string, base = ''): string {
  const { prefix } = localeInfo(locale)
  if (!prefix)
    return `${base}${path}`
  if (path === '/')
    return `${base}/${prefix}`
  return `${base}/${prefix}${path}`
}
