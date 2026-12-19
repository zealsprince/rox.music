<script lang="ts">
  import { page } from '$app/state'
  import { SITE } from '$data/site'
  import { alternates, SOURCE_LOCALE } from '$lib/i18n'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    title: string
    description: string
    /** The exact <title>, bypassing the "<title> - rox" suffix. */
    fullTitle?: string
    image?: string
    /** Alt text for the social card, read out by screen readers on X and Mastodon. */
    imageAlt?: string
  }

  const { t, info, path } = i18n()

  const {
    title,
    description,
    fullTitle,
    image = '/social/default.png',
    imageAlt = t('social-image-alt'),
  }: Props = $props()

  // Prerendered, so page.url is the build-time URL and not the deployed origin.
  // The origin comes from SITE.
  const canonical = $derived(new URL(page.url.pathname, SITE.origin).href)
  const imageUrl = $derived(new URL(image, SITE.origin).href)
  const full = $derived(fullTitle ?? `${title} - ${SITE.name}`)

  // hreflang has to list this page too: Google discards a cluster whose pages
  // don't list themselves.
  const languages = alternates(path, SITE.origin)
</script>

<svelte:head>
  <title>{full}</title>
  <meta name="description" content={description} />
  <link rel="canonical" href={canonical} />

  {#each languages as { locale, url } (locale.id)}
    <link rel="alternate" hreflang={locale.htmlLang} href={url} />
    {#if locale.id === SOURCE_LOCALE}
      <link rel="alternate" hreflang="x-default" href={url} />
    {/if}
  {/each}

  <!--
    `index, follow` is the default. `max-image-preview:large` lifts the small
    thumbnail Google shows otherwise, and `max-snippet:-1` lifts the snippet cap.
  -->
  <meta name="robots" content="index, follow, max-image-preview:large, max-snippet:-1" />

  <meta property="og:type" content="website" />
  <meta property="og:site_name" content={SITE.name} />
  <meta property="og:locale" content={info.og} />
  {#each languages as { locale } (locale.id)}
    {#if locale.id !== info.id}
      <meta property="og:locale:alternate" content={locale.og} />
    {/if}
  {/each}
  <meta property="og:title" content={full} />
  <meta property="og:description" content={description} />
  <meta property="og:url" content={canonical} />
  <meta property="og:image" content={imageUrl} />
  <!-- Without dimensions a card can render cropped before the image lands. -->
  <meta property="og:image:width" content="1200" />
  <meta property="og:image:height" content="630" />
  <meta property="og:image:type" content="image/png" />
  <meta property="og:image:alt" content={imageAlt} />

  <meta name="twitter:card" content="summary_large_image" />
  <meta name="twitter:title" content={full} />
  <meta name="twitter:description" content={description} />
  <meta name="twitter:image" content={imageUrl} />
  <meta name="twitter:image:alt" content={imageAlt} />
</svelte:head>
