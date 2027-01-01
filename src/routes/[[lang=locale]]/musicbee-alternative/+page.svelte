<script lang="ts">
  import type { PageData } from './$types'
  import BenchmarkTable from '$components/BenchmarkTable.svelte'
  import DownloadButton from '$components/DownloadButton.svelte'
  import PageHead from '$components/PageHead.svelte'
  import Rich from '$components/Rich.svelte'
  import { YEAR } from '$data/site'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t } = i18n()
</script>

<PageHead
  key="musicbee-title"
  args={{ year: YEAR }}
  breadcrumb={t('musicbee-breadcrumb')}
  release={data.release}
  image="/social/musicbee.png"
  imageAlt={t('musicbee-title.image-alt')}
/>

<section class="shell narrow intro">
  <h1>{t('musicbee-h1')}</h1>
  <p class="prose lede">{t('musicbee-h1.lede')}</p>
  <DownloadButton release={data.release} />
</section>

<section class="shell narrow block">
  <h2>{t('musicbee-good')}</h2>
  <div class="prose">
    <p><Rich key="musicbee-good.p1" /></p>
    <p><Rich key="musicbee-good.p2" /></p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('musicbee-gaps')}</h2>
    <p class="prose intro-line">{t('musicbee-gaps.body')}</p>
    <ul class="limits">
      <li><Rich key="musicbee-gap-sync" /></li>
      <li><Rich key="musicbee-gap-radio" /></li>
      <li><Rich key="musicbee-gap-plugins" /></li>
      <li><Rich key="musicbee-gap-ffmpeg" /></li>
    </ul>
    <p class="method">{t('musicbee-gaps.close')}</p>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('musicbee-transfers')}</h2>
  <div class="prose">
    <p><Rich key="musicbee-transfers.p1" /></p>
    <p><Rich key="musicbee-transfers.p2" /></p>
    <p><Rich key="musicbee-transfers.p3" /></p>
    <p><Rich key="musicbee-transfers.p4" /></p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('musicbee-size')}</h2>
    <p class="prose">{t('musicbee-size.body')}</p>

    <BenchmarkTable system="windows" />
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('musicbee-split')}</h2>
  <div class="prose">
    <p>{t('musicbee-split.p1')}</p>
    <p>{t('musicbee-split.p2')}</p>
    <p class="aside">{t('musicbee-split.aside')}</p>
  </div>
</section>

<section class="block band closer">
  <div class="shell narrow">
    <h2>{t('musicbee-closer')}</h2>
    <p class="prose"><Rich key="musicbee-closer.body" /></p>
    <DownloadButton release={data.release} />
  </div>
</section>

<style>
  .intro-line {
    margin-bottom: var(--space-lg);
  }

  /* :global, because the bold run comes out of a message through {@html} and
     Svelte's scoping class never lands on it. */
  .limits :global(strong) {
    color: var(--text-bright);
    font-weight: 600;
  }

  .method {
    margin-top: var(--space-md);
    color: var(--text-muted);
    font-size: var(--step--1);
  }
</style>
