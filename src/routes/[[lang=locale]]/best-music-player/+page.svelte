<script lang="ts">
  import type { PageData } from './$types'
  import BenchmarkTable from '$components/BenchmarkTable.svelte'
  import Callout from '$components/Callout.svelte'
  import DownloadButton from '$components/DownloadButton.svelte'
  import Meta from '$components/Meta.svelte'
  import Rich from '$components/Rich.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { YEAR } from '$data/site'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t } = i18n()

  // The year comes from the build date. deploy.yml rebuilds daily.
  const TITLE = t('best-title', { year: YEAR })
  const DESCRIPTION = t('best-title.description')

  const CRITERIA = [
    'best-criterion-size',
    'best-criterion-read',
    'best-criterion-write',
    'best-criterion-layout',
    'best-criterion-yours',
  ]
</script>

<Meta
  title={t('best-breadcrumb')}
  fullTitle={TITLE}
  description={DESCRIPTION}
/>
<StructuredData
  release={data.release}
  name={TITLE}
  description={DESCRIPTION}
  breadcrumb={t('best-breadcrumb')}
/>

<section class="shell narrow intro">
  <h1>{TITLE}</h1>
  <p class="prose lede">{t('best-lede')}</p>

  <div class="disclosure">
    <Callout label={t('disclosure')}>
      <p>{t('best-disclosure')}</p>
    </Callout>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('best-criteria')}</h2>
  <ol class="criteria">
    {#each CRITERIA as key (key)}
      <li>
        <h3>{t(key)}</h3>
        <p>{t(`${key}.body`)}</p>
      </li>
    {/each}
  </ol>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('best-measured')}</h2>
    <p class="prose">{t('best-measured.body')}</p>

    <BenchmarkTable />
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('best-shortlist')}</h2>
  <div class="prose">
    <p><Rich key="best-shortlist.p1" /></p>
    <p><Rich key="best-shortlist.p2" /></p>
    <p><Rich key="best-shortlist.p3" /></p>
    <p class="aside">{t('best-shortlist.aside')}</p>
  </div>
</section>

<section class="block band closer">
  <div class="shell narrow">
    <h2>{t('best-closer')}</h2>
    <p class="prose">{t('best-closer.body')}</p>
    <DownloadButton release={data.release} />
  </div>
</section>

<style>
  .disclosure {
    max-width: 64ch;
    margin-top: var(--space-lg);
  }

  /* The five criteria climb down the full width in a ladder, each one starting
     halfway down the one before on the other side. */
  .block .criteria {
    grid-column: 1 / -1;
    display: grid;
    gap: var(--space-lg) var(--gap);
    margin: 0;
    padding: 0;
    list-style: none;
    counter-reset: criteria;
  }

  .criteria li {
    counter-increment: criteria;
    padding-top: var(--space-md);
    border-top: 1px solid var(--border);
  }

  .criteria li::before {
    content: counter(criteria, decimal-leading-zero);
    content: counter(criteria, decimal-leading-zero) / '';
    display: block;
    margin-bottom: 0.18em;
    color: var(--accent-text);
    font: 760 clamp(44px, 4.6vw, 92px) / 0.9 var(--font-display);
    font-variation-settings: 'wdth' 76;
    letter-spacing: -0.06em;
  }

  .criteria h3 {
    margin-bottom: var(--space-xs);
    font-size: var(--step-1);
  }

  .criteria p {
    max-width: 58ch;
    color: var(--text-secondary);
  }

  @media (min-width: 951px) {
    .block .criteria {
      grid-template-columns: repeat(12, minmax(0, 1fr));
      row-gap: 0;
    }

    .criteria li {
      grid-column: 1 / span 5;
      margin-bottom: var(--space-xl);
    }

    .criteria li:nth-child(even) {
      grid-column: 7 / span 5;
    }

    .criteria li:nth-child(1) {
      grid-row: 1 / span 2;
    }

    .criteria li:nth-child(2) {
      grid-row: 2 / span 2;
    }

    .criteria li:nth-child(3) {
      grid-row: 3 / span 2;
    }

    .criteria li:nth-child(4) {
      grid-row: 4 / span 2;
    }

    .criteria li:nth-child(5) {
      grid-row: 5 / span 2;
    }
  }
</style>
