<script lang="ts">
  import type { PageData } from './$types'
  import { base } from '$app/paths'
  import Callout from '$components/Callout.svelte'
  import DownloadButton from '$components/DownloadButton.svelte'
  import RadioFigure from '$components/home/RadioFigure.svelte'
  import Meta from '$components/Meta.svelte'
  import Rich from '$components/Rich.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t } = i18n()

  const TITLE = t('strm-title')
  const DESCRIPTION = t('strm-title.description')
</script>

<!-- The figure's script, on its own so other inner pages don't carry it. -->
<svelte:head>
  <script defer src="{base}/js/radio.js"></script>
</svelte:head>

<Meta title={t('page-stream')} fullTitle={TITLE} description={DESCRIPTION} />
<StructuredData
  release={data.release}
  name={TITLE}
  description={DESCRIPTION}
  breadcrumb={t('page-stream')}
/>

<section class="shell narrow intro">
  <h1>{t('strm-h1')}</h1>
  <p class="prose lede">{t('strm-h1.lede')}</p>
</section>

<section class="shell narrow block">
  <h2>{t('strm-server')}</h2>
  <div class="prose">
    <p>{t('strm-server.p1')}</p>
    <p>{t('strm-server.p2')}</p>
    <p>{t('strm-server.p3')}</p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('strm-radio')}</h2>
    <div class="prose">
      <p><Rich key="strm-radio.p1" /></p>
      <p>{t('strm-radio.p2')}</p>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('strm-rewind')}</h2>
  <div class="prose">
    <p>{t('strm-rewind.p1')}</p>
    <p>{t('strm-rewind.p2')}</p>
  </div>

  <!-- The same drawing as the home page's Radio tab, with its capture shelf. -->
  <div class="capture">
    <RadioFigure />
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('strm-capture')}</h2>
    <div class="prose">
      <p>{t('strm-capture.p1')}</p>
    </div>

    <div class="callout-wrap">
      <Callout>
        <p>{t('strm-capture.p2')}</p>
      </Callout>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('strm-plugins')}</h2>
  <p class="prose"><Rich key="strm-plugins.body" /></p>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('strm-scrobble')}</h2>
    <p class="prose">{t('strm-scrobble.body')}</p>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('strm-out')}</h2>
  <div class="prose">
    <p><Rich key="strm-out.p1" /></p>
    <p><Rich key="strm-out.p2" /></p>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('strm-limits')}</h2>
  <ul class="limits">
    <li>{t('strm-limit-hls')}</li>
    <li>{t('strm-limit-offline')}</li>
    <li>{t('strm-limit-transcode')}</li>
    <li>{t('strm-limit-out')}</li>
  </ul>

  <p class="aside">{t('strm-aside')}</p>
</section>

<section class="block band closer">
  <div class="shell narrow">
    <h2>{t('strm-closer')}</h2>
    <p class="prose"><Rich key="strm-closer.body" /></p>
    <DownloadButton release={data.release} />
  </div>
</section>
