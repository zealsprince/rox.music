<script lang="ts">
  import type { Release } from '$types/release'
  import Rich from '$components/Rich.svelte'
  import { oneClickAssets, PLATFORM_BY_ID } from '$data/platforms'
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'
  import { Download } from '@lucide/svelte'

  interface Props {
    release: Release
    centered?: boolean
  }

  const { release, centered = false }: Props = $props()

  const { t } = i18n()

  // enhance.js rewrites this to the direct asset once it knows the OS.
  const fallbackHref = SITE.releases

  // enhance.js has no locale, so it gets the whole sentence with a slot for the
  // platform name. Word order around the name differs per language.
  const detectedTemplate = t('download-cta-detected', { platform: '%s' })
</script>

<div class="wrap" class:centered>
  <a
    class="primary plain"
    href={fallbackHref}
    data-download-primary
    data-download-template={detectedTemplate}
  >
    <Download size={20} strokeWidth={2.2} aria-hidden="true" />
    <span data-download-label>{t('download-cta')}</span>
  </a>

  <!--
    enhance.js reads these hrefs to rewrite the button above. Anchors because a
    <link rel="prefetch"> would have the browser pull a whole download.
  -->
  {#each oneClickAssets(release) as asset (asset.platform)}
    <a
      hidden
      href={asset.url}
      data-download-asset={asset.platform}
      data-platform-label={PLATFORM_BY_ID[asset.platform].label}
    >
      {PLATFORM_BY_ID[asset.platform].label}
    </a>
  {/each}

  <p class="packaged"><Rich key="download-packaged" /></p>

  <p class="meta">
    <span>v{release.version}</span>
    <span>{t('download-meta.platforms')}</span>
    <span><Rich key="download-meta" /></span>
  </p>
</div>

<style>
  .wrap {
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    gap: var(--space-sm);
  }

  .centered {
    align-items: center;
    text-align: center;
  }

  .primary {
    display: inline-flex;
    align-items: center;
    gap: 0.5rem;
    background: var(--accent);
    color: var(--text-on-accent);
    font-weight: 600;
    font-size: var(--step-1);
    padding: 0.7em 1.4em;
    border: var(--hairline) solid var(--accent);
    border-radius: var(--download-radius);
    transition: background 0.15s ease;
  }

  .primary:hover {
    background: var(--accent-hover);
    border-color: var(--accent-hover);
    color: var(--text-on-accent);
  }

  .meta {
    display: flex;
    flex-wrap: wrap;
    gap: 2px 0;
    color: var(--text-muted);
    font-size: var(--step--1);
  }

  /* A hairline between the parts, where the line used to carry dots. */
  .meta span + span {
    margin-left: 0.8em;
    padding-left: 0.8em;
    border-left: 1px solid var(--border);
  }

  .wrap.centered .meta {
    justify-content: center;
  }

  .packaged {
    display: none;
    color: var(--text-secondary);
    font-size: var(--step--1);
  }

  :global(html[data-platform='linux']) .packaged {
    display: block;
  }
</style>
