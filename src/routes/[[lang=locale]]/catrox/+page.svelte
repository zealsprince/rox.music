<script lang="ts">
  import type { PageData } from './$types'
  import Callout from '$components/Callout.svelte'
  import DownloadButton from '$components/DownloadButton.svelte'
  import LookShot from '$components/LookShot.svelte'
  import Meta from '$components/Meta.svelte'
  import Rich from '$components/Rich.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { WORKSPACE_COUNT } from '$data/workspaces'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t } = i18n()

  const TITLE = t('catrox-title')
  const DESCRIPTION = t('catrox-title.description')
</script>

<Meta title="CaTRoX" fullTitle={TITLE} description={DESCRIPTION} />
<StructuredData
  release={data.release}
  name={TITLE}
  description={DESCRIPTION}
  breadcrumb="CaTRoX"
/>

<section class="shell narrow intro">
  <h1>{t('catrox-h1')}</h1>
  <p class="prose lede">{t('catrox-h1.lede')}</p>

  <div class="credit">
    <Callout label={t('catrox-credit')}>
      <p><Rich key="catrox-credit.body" /></p>
    </Callout>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('catrox-was')}</h2>
  <div class="prose">
    <p>{t('catrox-was.p1')}</p>
    <p>{t('catrox-was.p2')}</p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('catrox-nekorox')}</h2>
    <div class="prose">
      <p><Rich key="catrox-nekorox.p1" /></p>
      <p>{t('catrox-nekorox.p2')}</p>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('catrox-recreation')}</h2>
  <div class="prose">
    <p><Rich key="catrox-recreation.body" /></p>
  </div>

  <figure class="capture">
    <LookShot
      look="catrox"
      crop={{ x: 0, y: 0, w: 0.62, h: 0.96 }}
      alt={t('catrox-shot-alt')}
      width="min(54vw, 1000px)"
    />
  </figure>
  <div class="prose">
    <p>{t('catrox-recreation.after')}</p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('catrox-limits')}</h2>
    <ul class="limits">
      <li>{t('catrox-limit-panels')}</li>
      <li>{t('catrox-limit-youtube')}</li>
      <li>{t('catrox-limit-plugins')}</li>
      <li>{t('catrox-limit-fidelity')}</li>
    </ul>
    <p class="aside">{t('catrox-limits.aside')}</p>
  </div>
</section>

<section class="shell narrow block closer">
  <h2>{t('catrox-closer')}</h2>
  <p class="prose">
    <Rich key="catrox-closer.body" args={{ others: WORKSPACE_COUNT - 1 }} />
  </p>
  <DownloadButton release={data.release} />
</section>

<style>
  .credit {
    margin-top: var(--space-lg);
  }
</style>
