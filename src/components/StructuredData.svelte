<script lang="ts">
  import type { Release } from '$types/release'
  import { page } from '$app/state'
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    release?: Release
    name: string
    description: string
    image?: string
    breadcrumb?: string
  }

  const {
    release,
    name,
    description,
    image = '/social/default.png',
    breadcrumb,
  }: Props = $props()

  const { t, info } = i18n()

  const FEATURES = [
    'app-feature-panels',
    'app-feature-workspaces',
    'app-feature-tagging',
    'app-feature-gapless',
    'app-feature-dsp',
    'app-feature-exclusive',
    'app-feature-lyrics',
    'app-feature-scrobbling',
    'app-feature-radio',
    'app-feature-subsonic',
  ].map(key => t(key))

  // Prerendered, so page.url is the build-time URL. The origin comes from SITE or
  // every @id in the graph points at localhost.
  const canonical = $derived(new URL(page.url.pathname, SITE.origin).href)
  const imageUrl = $derived(new URL(image, SITE.origin).href)

  const graph = $derived({
    '@context': 'https://schema.org',
    '@graph': [
      {
        '@type': 'WebSite',
        '@id': `${SITE.origin}/#website`,
        'url': `${SITE.origin}/`,
        'name': SITE.name,
        'description': t('site-description'),
        'publisher': { '@id': `${SITE.origin}/#author` },
        'inLanguage': info.htmlLang,
      },
      {
        '@type': 'Person',
        '@id': `${SITE.origin}/#author`,
        'name': 'Andrew Lake',
        'url': 'https://zealsprince.com',
        'sameAs': ['https://github.com/zealsprince'],
      },
      {
        '@type': 'SoftwareApplication',
        '@id': `${SITE.origin}/#app`,
        'name': 'rox',
        'url': `${SITE.origin}/`,
        'applicationCategory': 'MultimediaApplication',
        'applicationSubCategory': 'Music player',
        'description': t('site-description'),
        'operatingSystem': 'Linux, macOS, Windows',
        'author': { '@id': `${SITE.origin}/#author` },
        'license': 'https://www.gnu.org/licenses/agpl-3.0.html',
        'isAccessibleForFree': true,
        'downloadUrl': `${SITE.origin}/download`,
        'installUrl': `${SITE.origin}/download`,
        'codeRepository': SITE.repo,
        'screenshot': `${SITE.origin}/social/default.png`,
        'softwareHelp': SITE.docs,
        'sameAs': [SITE.repo],
        'featureList': FEATURES,
        // Free software still needs an Offer for search engines to show it as free.
        'offers': {
          '@type': 'Offer',
          'price': '0',
          'priceCurrency': 'USD',
        },
        ...(release
          ? {
            softwareVersion: release.version,
            releaseNotes: release.url,
            datePublished: release.publishedAt,
          }
          : {}),
      },
      {
        '@type': 'WebPage',
        '@id': `${canonical}#webpage`,
        'url': canonical,
        name,
        description,
        'isPartOf': { '@id': `${SITE.origin}/#website` },
        'about': { '@id': `${SITE.origin}/#app` },
        'primaryImageOfPage': imageUrl,
        'inLanguage': info.htmlLang,
        ...(breadcrumb ? { breadcrumb: { '@id': `${canonical}#breadcrumb` } } : {}),
      },
      ...(breadcrumb
        ? [{
          '@type': 'BreadcrumbList',
          '@id': `${canonical}#breadcrumb`,
          'itemListElement': [
            { '@type': 'ListItem', 'position': 1, 'name': 'rox', 'item': `${SITE.origin}/` },
            { '@type': 'ListItem', 'position': 2, 'name': breadcrumb },
          ],
        }]
        : []),
    ],
  })

  // Two escapes for two parsers. `\\u003c` replaces every `<` in the JSON, so no
  // string value can close the script element in the browser. `<\/script>` in
  // the tag below keeps Svelte's compiler from ending this script section.
  const json = $derived(JSON.stringify(graph).replace(/</g, '\\u003c'))
  const tag = $derived(`<script type="application/ld+json">${json}<\/script>`)
</script>

<svelte:head>
  <!--
    There is no way to emit an ld+json script tag from Svelte markup without
    {@html}. The payload is JSON.stringify of site constants and the GitHub
    release, with every `<` escaped, rendered at prerender and never from
    user input.
  -->
  <!-- eslint-disable-next-line svelte/no-at-html-tags -->
  {@html tag}
</svelte:head>
