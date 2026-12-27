<script lang="ts">
  import type { PlatformPage } from '$data/platform-pages'
  import type { Release } from '$types/release'
  import DownloadButton from '$components/DownloadButton.svelte'
  import PageHead from '$components/PageHead.svelte'
  import PlatformIcon from '$components/PlatformIcon.svelte'
  import Rich from '$components/Rich.svelte'
  import { armAssets, PLATFORM_BY_ID } from '$data/platforms'
  import { WORKSPACE_COUNT } from '$data/workspaces'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    page: PlatformPage
    release: Release
  }

  const { page, release }: Props = $props()

  const { t } = i18n()

  const label = $derived(PLATFORM_BY_ID[page.id].label)

  const limits = $derived(page.armLimit && armAssets(release, PLATFORM_BY_ID[page.id]).length > 0
    ? [page.armLimit, ...page.limits.slice(1)]
    : page.limits)

  // The macOS messages count the shipped workspaces, so every message gets the
  // argument. Fluent ignores an unused one and renders a missing one raw.
  const ARGS = { count: WORKSPACE_COUNT }
</script>

<PageHead
  key={page.key}
  args={ARGS}
  breadcrumb={t('platform-breadcrumb', { platform: label })}
  {release}
  image="/social/{page.id}.png"
  imageAlt={t(`${page.key}.image-alt`)}
/>

<section class="shell narrow intro">
  <p class="eyebrow">
    <PlatformIcon platform={page.id} size={18} />
    {label}
  </p>
  <h1>{t(`${page.key}.h1`, ARGS)}</h1>
  <p class="prose lede">{t(`${page.key}.lede`, ARGS)}</p>
  <DownloadButton {release} />
</section>

{#each page.sections as section, index (section.heading)}
  <section class="block" class:band={index % 2 === 1}>
    <div class="shell narrow">
      <h2>{t(section.heading)}</h2>
      <div class="prose">
        {#each section.body as paragraph (paragraph)}
          <p><Rich key={paragraph} args={ARGS} /></p>
        {/each}
        {#if section.commands}
          <pre><code>{section.commands.join('\n')}</code></pre>
        {/if}
      </div>
    </div>
  </section>
{/each}

<section class="shell narrow block">
  <h2>{t('platform-limits', { platform: label })}</h2>
  <ul class="limits">
    {#each limits as limit (limit)}
      <li><Rich key={limit} args={ARGS} /></li>
    {/each}
  </ul>
  <p class="aside">{t(`${page.key}.aside`, ARGS)}</p>
</section>

<section class="block band closer">
  <div class="shell narrow">
    <h2>{t('platform-closer')}</h2>
    <p class="prose">{t('platform-closer.body')}</p>
    <DownloadButton {release} />
    <p class="prose fine">
      <Rich key="platform-more" />
      <Rich key="{page.key}.siblings" />
    </p>
  </div>
</section>

<style>
  .eyebrow {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    margin-bottom: var(--space-md);
    color: var(--accent-text);
    font: 520 clamp(11px, 0.82vw, 14px) / 1.4 var(--font-mono);
    text-transform: uppercase;
    letter-spacing: 0.065em;
  }

  .fine {
    margin-top: var(--space-md);
    color: var(--text-muted);
    font-size: var(--step--1);
  }
</style>
