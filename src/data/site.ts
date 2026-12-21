/** Addresses and identifiers, the same in every language. */
export const SITE = {
  name: 'rox',
  origin: 'https://rox.music',
  repo: 'https://github.com/zealsprince/rox',
  issues: 'https://github.com/zealsprince/rox/issues/new/choose',
  releases: 'https://github.com/zealsprince/rox/releases',
  docs: 'https://github.com/zealsprince/rox/tree/main/docs',
  pluginGuide: 'https://github.com/zealsprince/rox/blob/main/README_PLUGINS.md',
  rendererGuide: 'https://github.com/zealsprince/rox/blob/main/README_RENDERERS.md',
  // The web listing of what the in-app Add-ons window installs.
  addons: 'https://addons.rox.music',
  translate: 'https://hosted.weblate.org/projects/rox/',
  // #rox on irc.hivecom.net. Port 6697 is what ircs:// implies, but clients
  // handle the bare scheme inconsistently.
  chatDirect: 'ircs://irc.hivecom.net:6697/rox',
  chat: 'https://hivecom.net/chat?channel=rox',
  discord: 'https://discord.gg/QAynRTUHG5',
} as const

/** The social card a page gets when it doesn't name its own. */
export const DEFAULT_IMAGE = '/social/default.png'

/**
 * A site path as a full URL on the deployed origin. Prerendered pages see the
 * build-time URL, so anything absolute has to come from SITE.
 */
export function absolute(path: string): string {
  return new URL(path, SITE.origin).href
}

/**
 * Evaluated at prerender, and deploy.yml rebuilds daily. A string because Fluent
 * number-formats numeric arguments per locale: 2026 renders as "2,026" or "2.026".
 */
export const YEAR = String(new Date().getFullYear())
