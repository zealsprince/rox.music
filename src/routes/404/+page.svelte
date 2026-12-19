<!--
  Prerenders to build/404.html, the file GitHub Pages serves for an unmatched
  path.
-->
<script lang="ts">
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'

  const { t, href } = i18n()
</script>

<!--
  GitHub Pages serves one 404.html for every unmatched path, /de/nonsense
  included, so a translated copy could never be routed to.
-->
<svelte:head>
  <title>{t('notfound-title')} - {SITE.name}</title>
  <meta name="description" content={t('notfound-title.description')} />
  <meta name="robots" content="noindex, follow" />
</svelte:head>

<section class="shell intro">
  <p class="code">404</p>
  <h1>{t('notfound-h1')}</h1>
  <nav class="links" aria-label={t('notfound-nav')}>
    <a href={href('/download')}>{t('download-cta')}</a>
    <a href={href('/')}>{t('nav-home')}</a>
  </nav>
</section>

<style>
  /* One plate that fills the page down to the footer. This style only loads
     on this page. */
  :global(main) {
    display: flex;
    flex-direction: column;
  }

  .intro {
    flex: 1 0 auto;
    min-height: 62vh;
  }

  .code {
    margin-bottom: var(--space-sm);
    color: var(--accent-text);
    font: 500 var(--step-1) / 1 var(--font-mono);
    letter-spacing: 0.08em;
  }

  .links {
    display: flex;
    flex-wrap: wrap;
    gap: var(--space-md) var(--space-lg);
    margin-top: var(--space-xl);
    font-size: var(--step-1);
  }
</style>
