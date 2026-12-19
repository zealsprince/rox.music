<script lang="ts">
  import type { PageData } from './$types'
  import Callout from '$components/Callout.svelte'
  import DownloadButton from '$components/DownloadButton.svelte'
  import LookShot from '$components/LookShot.svelte'
  import Meta from '$components/Meta.svelte'
  import Rich from '$components/Rich.svelte'
  import Screenshot from '$components/Screenshot.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { WORKSPACE_COUNT } from '$data/workspaces'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t } = i18n()

  const TITLE = t('neko-title')
  const DESCRIPTION = t('neko-title.description')

  const CARRIED = [
    { key: 'neko-had-nav', kept: true },
    { key: 'neko-had-mini', kept: true },
    { key: 'neko-had-ontop', kept: false },
    { key: 'neko-had-ratings', kept: true },
    { key: 'neko-had-youtube', kept: false },
    { key: 'neko-had-covers', kept: true },
    { key: 'neko-had-lyrics', kept: true },
    { key: 'neko-had-viz', kept: true },
    { key: 'neko-had-discord', kept: true },
    { key: 'neko-had-bio', kept: true },
    { key: 'neko-had-lastfm', kept: true },
  ]
</script>

<Meta title="NekoRoX" fullTitle={TITLE} description={DESCRIPTION} />
<StructuredData
  release={data.release}
  name={TITLE}
  description={DESCRIPTION}
  breadcrumb="NekoRoX"
/>

<section class="shell narrow intro">
  <h1>{t('neko-h1')}</h1>
  <p class="prose lede"><Rich key="neko-h1.lede" /></p>

  <figure class="portrait">
    <Screenshot
      id="nekorox"
      alt={t('neko-shot-alt')}
      sizes="(min-width: 640px) 560px, 88vw"
    />
    <figcaption>{t('neko-shot-caption')}</figcaption>
  </figure>
</section>

<section class="shell narrow block">
  <h2>{t('neko-was')}</h2>
  <div class="prose">
    <p><Rich key="neko-was.p1" /></p>
    <p><Rich key="neko-was.p2" /></p>
  </div>

  <div class="callout-wrap">
    <Callout label={t('neko-where')}>
      <p><Rich key="neko-where.body" /></p>
    </Callout>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('neko-alpha')}</h2>
    <div class="prose">
      <p><Rich key="neko-alpha.body" /></p>
    </div>

    <figure class="capture portrait-side">
      <Screenshot
        id="alpharox"
        alt={t('neko-alpha.alt')}
        sizes="(min-width: 951px) min(40vw, 640px), (min-width: 640px) 560px, 88vw"
        lightSource
      />
    </figure>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('neko-stopped')}</h2>
  <div class="prose">
    <p>{t('neko-stopped.p1')}</p>
    <p>{t('neko-stopped.p2')}</p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('neko-rox')}</h2>
    <div class="prose">
      <p><Rich key="neko-rox.body" args={{ others: WORKSPACE_COUNT - 2 }} /></p>
    </div>

    <!-- Cut to the same upright frame as the NekoRoX shot above, for the
         comparison the text draws. -->
    <figure class="capture portrait-side">
      <LookShot
        look="default"
        crop={{ x: 0, y: 0, w: 0.62, h: 1 }}
        alt={t('neko-default-alt')}
        width="min(40vw, 640px)"
      />
    </figure>

    <h3>{t('neko-carried')}</h3>
    <ul class="carried wide">
      {#each CARRIED as row (row.key)}
        <li class:gone={!row.kept}>
          <span class="had">{t(row.key)}</span>
          <span class="now">{t(`${row.key}.now`)}</span>
        </li>
      {/each}
    </ul>

    <p class="prose after-list">{t('neko-carried.after')}</p>
  </div>
</section>

<section class="shell narrow block closer">
  <h2>{t('neko-closer')}</h2>
  <p class="prose">
    <Rich key="neko-closer.body" args={{ count: WORKSPACE_COUNT }} />
  </p>
  <DownloadButton release={data.release} />
</section>

<style>
  .portrait {
    max-width: 560px;
    margin-block: var(--space-xl) 0;
    margin-right: 0;
  }

  .portrait figcaption {
    margin-top: var(--space-sm);
    color: var(--text-secondary);
    font-size: var(--step--1);
  }

  .portrait-side {
    max-width: 640px;
  }

  .block h3 {
    margin-block: var(--space-xl) var(--space-md);
    font-size: var(--step-2);
  }

  /* What NekoRoX had, and where each thing went, ruled in two columns. */
  .carried {
    display: grid;
    margin: 0;
    padding: 0;
    border-bottom: 1px solid var(--border);
    list-style: none;
  }

  .carried li {
    display: grid;
    gap: 0.2rem;
    padding-block: 0.8em 0.9em;
    border-top: 1px solid var(--border);
  }

  .had {
    color: var(--text-muted);
    font: 500 var(--step--1) / 1.4 var(--font-mono);
  }

  .now {
    color: var(--text-secondary);
  }

  .gone .had {
    text-decoration: line-through;
  }

  .gone .now {
    color: var(--text-muted);
  }

  .after-list {
    margin-top: var(--space-lg);
  }

  @media (min-width: 951px) {
    .carried {
      grid-template-columns: repeat(2, minmax(0, 1fr));
      column-gap: var(--gap);
    }
  }
</style>
