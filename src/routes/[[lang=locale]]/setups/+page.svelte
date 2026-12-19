<script lang="ts">
  import type { PageData } from './$types'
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

  const TITLE = t('setup-title')
  const DESCRIPTION = t('setup-title.description')

  // A figure beside the text takes about half the content width, and a piece
  // of the pair about a third.
  const SIDE = '(min-width: 951px) min(54vw, 1000px), 88vw'
  const HALF = '(min-width: 951px) min(34vw, 640px), 88vw'
</script>

<Meta title={t('page-setups')} fullTitle={TITLE} description={DESCRIPTION} />
<StructuredData
  release={data.release}
  name={TITLE}
  description={DESCRIPTION}
  breadcrumb={t('page-setups')}
/>

<section class="shell narrow intro">
  <h1>{t('setup-h1')}</h1>
  <p class="prose lede">{t('setup-h1.lede')}</p>
</section>

<section class="shell narrow block">
  <h2>{t('setup-tag')}</h2>
  <div class="prose">
    <p>{t('setup-tag.p1')}</p>
    <p><Rich key="setup-tag.p2" /></p>
    <p><Rich key="setup-tag.p3" /></p>
  </div>

  <!-- Two pieces of the tagging window: the counts, and the form they lead to. -->
  <figure class="capture pair">
    <div class="first">
      <Screenshot id="setup-health-tiles" alt={t('setup-tag.tiles-alt')} sizes={HALF} />
    </div>
    <div class="second">
      <Screenshot id="setup-tag-editor" alt={t('setup-tag.form-alt')} sizes={HALF} />
    </div>
  </figure>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('setup-listen')}</h2>
    <div class="prose">
      <p>{t('setup-listen.p1')}</p>
      <p><Rich key="setup-listen.p2" /></p>
    </div>

    <figure class="capture">
      <Screenshot id="setup-cinema-slice" alt={t('setup-listen.alt')} sizes={SIDE} />
    </figure>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('setup-mini')}</h2>
  <div class="prose">
    <p>{t('setup-mini.p1')}</p>
    <p>{t('setup-mini.p2')}</p>
  </div>

  <div class="capture minis">
    <Screenshot id="setup-mini-llama" alt={t('setup-mini.llama-alt')} sizes="(min-width: 600px) 510px, 88vw" />
    <Screenshot id="setup-mini-metro" alt={t('setup-mini.metro-alt')} sizes="320px" />
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('setup-stage')}</h2>
    <div class="prose">
      <p>{t('setup-stage.p1')}</p>
      <p>{t('setup-stage.p2')}</p>
    </div>

    <figure class="capture tall">
      <Screenshot id="setup-canvas-slice" alt={t('setup-stage.alt')} sizes={SIDE} />
    </figure>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('setup-remote')}</h2>
  <div class="prose">
    <p>{t('setup-remote.p1')}</p>
    <p><Rich key="setup-remote.p2" /></p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('setup-portable')}</h2>
    <p class="prose"><Rich key="setup-portable.body" /></p>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('setup-share')}</h2>
  <div class="prose">
    <p><Rich key="setup-share.p1" /></p>
    <p>{t('setup-share.p2')}</p>
  </div>

  <!-- The workspace picked in the bar below, as the thing you'd hand over. -->
  <figure class="capture">
    <LookShot width="min(48vw, 900px)" />
  </figure>
</section>

<section class="block band closer">
  <div class="shell narrow">
    <h2>{t('setup-closer')}</h2>
    <p class="prose"><Rich key="setup-closer.body" args={{ count: WORKSPACE_COUNT }} /></p>
    <DownloadButton release={data.release} />
  </div>
</section>

<style>
  /* The counts and the form overlap on a diagonal, the form lower and to the
     left, over the counts' corner. */
  .pair {
    display: grid;
    grid-template-columns: repeat(10, minmax(0, 1fr));
  }

  .pair .first {
    grid-column: 3 / -1;
    grid-row: 1;
  }

  .pair .second {
    grid-column: 1 / span 7;
    grid-row: 1;
    align-self: end;
    margin-bottom: -12%;
    box-shadow: 0 18px 48px rgb(0 0 0 / 0.45);
  }

  @media (max-width: 950px) {
    .pair .second {
      margin-bottom: 0;
      transform: translateY(18%);
    }

    .pair {
      margin-bottom: 18%;
    }
  }

  /* The canvas slice is taller than it is wide, so it's held to a column. */
  .tall {
    max-width: 640px;
  }

  /* Both mini layouts at their own size, side by side where they fit. */
  .minis {
    display: flex;
    flex-wrap: wrap;
    align-items: flex-end;
    gap: clamp(16px, 2vw, 32px);
  }

  /* Beside the text the column is narrower than both at full size, so they
     share it in proportion to their widths and stay side by side. */
  @media (min-width: 951px) {
    .minis {
      display: grid;
      grid-template-columns: 510fr 320fr;
    }
  }
</style>
