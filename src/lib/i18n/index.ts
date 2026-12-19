/**
 * Fluent messages resolved against the URL's locale. The locale is always an
 * argument, never a global, since one prerender process renders every locale.
 * Every lookup falls back to the source locale.
 */

import type { LocaleInfo } from './registry'
import { base } from '$app/paths'
import { SITE } from '$data/site'
import { FluentBundle, FluentResource } from '@fluent/bundle'
import { localeInfo, localePath, LOCALES, SOURCE_LOCALE } from './registry'

export type MessageArgs = Record<string, string | number>

export { LOCALE_IDS, LOCALE_PREFIXES, localeFromPath, localeInfo, LOCALES, SOURCE_LOCALE } from './registry'
export type { LocaleInfo }

/** Globbed, so a new locale is one registry row and one ftl file. */
const SOURCES = import.meta.glob('/src/locales/*/rox.ftl', {
  query: '?raw',
  import: 'default',
  eager: true,
}) as Record<string, string>

/** Parsed once per process, which for a prerender is once per build. */
const BUNDLES: Map<string, FluentBundle> = new Map()

function bundle(locale: string): FluentBundle {
  const existing = BUNDLES.get(locale)
  if (existing)
    return existing

  const source = SOURCES[`/src/locales/${locale}/rox.ftl`]
  if (source === undefined)
    throw new Error(`no catalog at src/locales/${locale}/rox.ftl`)

  // Fluent wraps every placeable in FSI/PDI bidi marks by default, which land in
  // the HTML as invisible characters. Needs revisiting for an RTL locale.
  const created = new FluentBundle(localeInfo(locale).htmlLang, { useIsolating: false })
  const errors = created.addResource(new FluentResource(source))
  for (const error of errors)
    console.warn(`[i18n] ${locale}: ${error.message}`)

  BUNDLES.set(locale, created)
  return created
}

/** Warned about once. A key resolved in a loop would otherwise fill the log. */
const MISSING = new Set<string>()

function warnMissing(key: string): void {
  if (MISSING.has(key))
    return
  MISSING.add(key)
  console.warn(`[i18n] no locale carries ${key}`)
}

/**
 * Resolve a message. A `.` reaches into an attribute, mirroring ftl syntax and
 * the app's `t!`: `"nav-download.title"` is the title attribute of
 * `nav-download`.
 */
export function translate(locale: string, key: string, args?: MessageArgs): string {
  const [id, attr] = splitKey(key)

  for (const candidate of [locale, SOURCE_LOCALE]) {
    const message = bundle(candidate).getMessage(id)
    if (!message)
      continue
    const pattern = attr ? message.attributes[attr] : message.value
    if (!pattern)
      continue

    const errors: Error[] = []
    const text = bundle(candidate).formatPattern(pattern, args, errors)
    for (const error of errors)
      console.warn(`[i18n] formatting ${key} in ${candidate}: ${error.message}`)
    return decorate(text)
  }

  warnMissing(key)
  return `⟦${key}⟧`
}

function splitKey(key: string): [string, string | null] {
  const dot = key.indexOf('.')
  return dot === -1 ? [key, null] : [key.slice(0, dot), key.slice(dot + 1)]
}

/**
 * Pseudo-locale, on when ROX_PSEUDOLOCALE is set: brackets and a third of padding
 * on every string. A build with it set ships the brackets.
 */
function decorate(text: string): string {
  if (!import.meta.env.ROX_PSEUDOLOCALE)
    return text
  const pad = '~'.repeat(Math.ceil([...text].length / 3))
  return `⟦${text}${pad}⟧`
}

export interface Translator {
  locale: string
  info: LocaleInfo
  t: (key: string, args?: MessageArgs) => string
  /** Inline markup rendered to HTML. Use `<Rich>` rather than `{@html}` on this yourself. */
  rich: (key: string, args?: MessageArgs) => string
  /** A site path in this locale: `href('/download')`. */
  href: (path: string) => string
  /** The same page in another locale. */
  alternate: (locale: string, path: string) => string
}

export function translator(locale: string): Translator {
  return {
    locale,
    info: localeInfo(locale),
    t: (key, args) => translate(locale, key, args),
    rich: (key, args) => renderRich(locale, translate(locale, key, args)),
    href: path => localePath(locale, path, base),
    alternate: (other, path) => localePath(other, path, base),
  }
}

/**
 * Named link targets for messages: `[the source](@repo)`. `rel="me"` on @author
 * is what identity verification reads.
 */
const ALIASES: Record<string, { href: string, rel?: string, plain?: boolean }> = {
  '@repo': { href: SITE.repo },
  '@issues': { href: SITE.issues },
  '@releases': { href: SITE.releases },
  '@docs': { href: SITE.docs },
  '@readme-dev': { href: `${SITE.repo}#development` },
  '@chat': { href: SITE.chat },
  '@chat-direct': { href: SITE.chatDirect },
  '@author': { href: 'https://zealsprince.com', rel: 'me' },
  '@license': { href: 'https://www.gnu.org/licenses/agpl-3.0.html', rel: 'license noreferrer' },
  '@gpui': { href: 'https://gpui.rs' },
  '@zed': { href: 'https://zed.dev' },
  '@aur': { href: 'https://aur.archlinux.org/packages/rox-player' },
  '@flake': { href: 'https://github.com/zealsprince/rox/blob/main/flake.nix' },
  '@lrclib': { href: 'https://lrclib.net' },
  '@musicbrainz': { href: 'https://musicbrainz.org' },
  '@lastfm': { href: 'https://www.last.fm' },
  '@foobar': { href: 'https://www.foobar2000.org' },
  '@musicbee': { href: 'https://getmusicbee.com' },
  '@mp3tag': { href: 'https://www.mp3tag.de/en/' },
  '@icecast': { href: 'https://icecast.org' },
  '@mcp-spec': { href: 'https://modelcontextprotocol.io' },
  '@plugin-guide': { href: SITE.pluginGuide },
  '@plugin-examples': { href: `${SITE.repo}/tree/main/examples/plugins` },
  '@plugin-archive': { href: `${SITE.repo}/tree/main/examples/plugins/internet-archive` },
  '@renderer-guide': { href: SITE.rendererGuide },
  '@renderer-examples': { href: `${SITE.repo}/tree/main/examples/renderers` },
  '@addons': { href: SITE.addons },
  '@deadbeef': { href: 'https://github.com/DeaDBeeF-Player/deadbeef', plain: true },
}

/**
 * Turns `[text](/path)`, `**bold**`, `_italic_` and `` `code` `` in a message into
 * HTML. The message is escaped first, so the only tags that can reach the page
 * are these four. The input is a catalog we ship, never a visitor's.
 */
export function renderRich(locale: string, text: string): string {
  const escaped = escapeHtml(text)
  const link = /\[([^\]]+)\]\(([^)\s]+)\)/g

  // Emphasis runs between links, never across them: an underscore in a label and
  // one in its URL would otherwise pair up as italics and eat the link.
  let out = ''
  let cursor = 0

  for (const match of escaped.matchAll(link)) {
    const [whole, label, target] = match
    out += inline(escaped.slice(cursor, match.index))

    const { href, rel, plain } = resolveTarget(locale, target)
    const attrs = `${plain ? ' class="plain"' : ''}${rel ? ` rel="${rel}"` : ''}`
    out += `<a href="${href}"${attrs}>${inline(label)}</a>`

    cursor = match.index + whole.length
  }

  return out + inline(escaped.slice(cursor))
}

interface ResolvedTarget {
  href: string
  rel: string
  /** Suppresses the outbound arrow app.scss puts after every external link. */
  plain: boolean
}

function resolveTarget(locale: string, target: string): ResolvedTarget {
  if (target.startsWith('@')) {
    const alias = ALIASES[target]
    if (!alias)
      throw new Error(`no link alias ${target}`)
    return { href: alias.href, rel: alias.rel ?? 'noreferrer', plain: alias.plain ?? false }
  }
  if (/^[a-z]+:/i.test(target))
    return { href: target, rel: 'noreferrer', plain: false }

  // A hash rides along outside the path, so `/#looks` comes out as `/de#looks`
  // and the localized root keeps its no-trailing-slash form.
  const [path, hash] = target.split('#')

  return { href: `${localePath(locale, path, base)}${hash ? `#${hash}` : ''}`, rel: '', plain: false }
}

/**
 * Code spans come out first and go back in last, so the underscores in
 * `R128_TRACK_GAIN` aren't read as emphasis.
 */
function inline(text: string): string {
  // A private-use codepoint as the placeholder: escapeHtml has already run, so
  // nothing in the message can be mistaken for one.
  const code: string[] = []
  const held = text.replace(/`([^`]+)`/g, (_, inner: string) => {
    code.push(inner)
    return `\uE000${code.length - 1}\uE000`
  })

  return held
    .replace(/\*\*([^*]+)\*\*/g, '<strong>$1</strong>')
    .replace(/_([^_]+)_/g, '<em>$1</em>')
    .replace(/\uE000(\d+)\uE000/g, (_, index: string) => `<code>${code[Number(index)]}</code>`)
}

function escapeHtml(text: string): string {
  return text
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
}

/** Every locale's URL for one path, source locale first. */
export function alternates(path: string, origin: string): { locale: LocaleInfo, url: string }[] {
  return LOCALES.map(locale => ({
    locale,
    url: new URL(localePath(locale.id, path), origin).href,
  }))
}

/** The inverse of `localePath`: `/de/download` -> `/download`. */
export function sourcePath(pathname: string): string {
  const stripped = pathname.replace(/\/$/, '') || '/'
  const segments = stripped.split('/').filter(Boolean)
  const first = segments[0]
  if (LOCALES.some(locale => locale.prefix !== '' && locale.prefix === first))
    segments.shift()
  return segments.length ? `/${segments.join('/')}` : '/'
}

export { localePath }
