<script lang="ts">
  import type { PageData } from './$types'
  import DownloadButton from '$components/DownloadButton.svelte'
  import Meta from '$components/Meta.svelte'
  import Rich from '$components/Rich.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t } = i18n()

  const TITLE = t('made-title')
  const DESCRIPTION = t('made-title.description')
</script>

<Meta title={TITLE} fullTitle={TITLE} description={DESCRIPTION} />
<StructuredData
  release={data.release}
  name={TITLE}
  description={DESCRIPTION}
  breadcrumb={TITLE}
/>

<section class="shell narrow intro">
  <h1>{t('made-h1')}</h1>
  <p class="prose lede">{t('made-h1.lede')}</p>
</section>

<section class="shell narrow block">
  <h2>{t('made-who')}</h2>
  <div class="prose">
    <p>{t('made-who.p1')}</p>
    <p>{t('made-who.p2')}</p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('made-stack')}</h2>
    <div class="prose">
      <p><Rich key="made-stack.p1" /></p>
      <p>{t('made-stack.p2')}</p>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('made-measure')}</h2>
  <div class="prose">
    <p><Rich key="made-measure.p1" /></p>
    <p>{t('made-measure.p2')}</p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('made-gates')}</h2>
    <div class="prose">
      <p>{t('made-gates.p1')}</p>
      <p>{t('made-gates.p2')}</p>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('made-sandbox')}</h2>
  <p class="prose"><Rich key="made-sandbox.body" /></p>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('made-network')}</h2>
    <div class="prose">
      <p>{t('made-network.p1')}</p>
      <p>{t('made-network.p2')}</p>
      <p>{t('made-network.p3')}</p>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('made-languages')}</h2>
  <p class="prose"><Rich key="made-languages.body" /></p>
</section>

<section class="shell narrow block">
  <h2>{t('made-licence')}</h2>
  <p class="prose"><Rich key="made-licence.body" /></p>
</section>

<section class="block band closer">
  <div class="shell narrow">
    <h2>{t('made-closer')}</h2>
    <p class="prose"><Rich key="made-closer.body" /></p>
    <DownloadButton release={data.release} />
  </div>
</section>
