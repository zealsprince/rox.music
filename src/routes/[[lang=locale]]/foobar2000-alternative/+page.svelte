<script lang="ts">
  import type { PageData } from './$types'
  import DownloadButton from '$components/DownloadButton.svelte'
  import LookShot from '$components/LookShot.svelte'
  import PageHead from '$components/PageHead.svelte'
  import Rich from '$components/Rich.svelte'
  import { armAssets, PLATFORM_BY_ID } from '$data/platforms'
  import { YEAR } from '$data/site'
  import { WORKSPACE_COUNT } from '$data/workspaces'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t } = i18n()

  const ARM_NOTES: Record<string, string> = $derived({
    ...(armAssets(data.release, PLATFORM_BY_ID.linux).length > 0 && { 'fb-row-linux': 'linux-limit-arm' }),
    ...(armAssets(data.release, PLATFORM_BY_ID.windows).length > 0 && { 'fb-row-windows': 'windows-limit-arm' }),
  })

  function roxCell(key: string): string {
    const note = ARM_NOTES[key]
    return note ? `${t(`${key}.rox`)} ${t(note)}` : t(`${key}.rox`)
  }

  const ROWS = [
    { key: 'fb-row-linux', win: 'rox' },
    { key: 'fb-row-macos', win: 'even' },
    { key: 'fb-row-windows', win: 'even' },
    { key: 'fb-row-panels', win: 'even' },
    { key: 'fb-row-sharing', win: 'rox' },
    { key: 'fb-row-source', win: 'rox' },
    { key: 'fb-row-components', win: 'foobar2000' },
    { key: 'fb-row-maturity', win: 'foobar2000' },
    { key: 'fb-row-footprint', win: 'foobar2000' },
  ]
</script>

<PageHead
  key="fb-title"
  args={{ year: YEAR }}
  breadcrumb={t('fb-breadcrumb')}
  release={data.release}
  image="/social/foobar2000.png"
  imageAlt={t('fb-title.image-alt')}
/>

<section class="shell narrow intro">
  <h1>{t('fb-h1')}</h1>
  <p class="prose lede">{t('fb-h1.lede')}</p>
  <DownloadButton release={data.release} />
</section>

<section class="shell narrow block">
  <h2>{t('fb-right')}</h2>
  <div class="prose">
    <p><Rich key="fb-right.p1" /></p>
    <p>{t('fb-right.p2')}</p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('fb-leaves')}</h2>
    <div class="prose">
      <p>{t('fb-leaves.p1')}</p>
      <p>{t('fb-leaves.p2')}</p>
      <p>{t('fb-leaves.p3')}</p>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('fb-does')}</h2>
  <div class="prose">
    <p><Rich key="fb-does.p1" /></p>
    <p><Rich key="fb-does.p2" args={{ count: WORKSPACE_COUNT }} /></p>
  </div>

  <figure class="capture">
    <LookShot
      look="catrox"
      crop={{ x: 0, y: 0, w: 0.62, h: 0.96 }}
      alt={t('fb-shot-alt')}
      width="min(54vw, 1000px)"
    />
  </figure>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('fb-table')}</h2>
    <div class="table-scroll">
      <table>
        <caption class="visually-hidden">{t('fb-table.caption')}</caption>
        <thead>
          <tr>
            <th scope="col">{t('fb-table.area')}</th>
            <th scope="col">Foobar2000</th>
            <th scope="col">rox</th>
          </tr>
        </thead>
        <tbody>
          {#each ROWS as row (row.key)}
            <tr>
              <th scope="row">{t(row.key)}</th>
              <td class:loses={row.win === 'rox'}>{t(`${row.key}.fb`)}</td>
              <td class:loses={row.win === 'foobar2000'}>{roxCell(row.key)}</td>
            </tr>
          {/each}
        </tbody>
      </table>
    </div>
    <p class="method">{t('fb-table.method')}</p>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('fb-not')}</h2>
  <div class="prose">
    <p>{t('fb-not.p1')}</p>
    <p>{t('fb-not.p2')}</p>
    <p>{t('fb-not.p3')}</p>
    <p class="aside">{t('fb-not.aside')}</p>
  </div>
</section>

<section class="block band closer">
  <div class="shell narrow">
    <h2>{t('fb-closer')}</h2>
    <p class="prose">{t('fb-closer.body')}</p>
    <DownloadButton release={data.release} />
    <p class="prose fine"><Rich key="fb-closer.fine" /></p>
  </div>
</section>

<style>
  .table-scroll {
    margin-block: var(--space-lg) var(--space-sm);
    overflow-x: auto;
    border: var(--hairline) solid var(--border);
  }

  table {
    width: 100%;
    border-collapse: collapse;
    font-size: var(--step--1);
  }

  th,
  td {
    text-align: left;
    padding: 0.6rem var(--space-md);
    border-bottom: var(--hairline) solid var(--border);
    vertical-align: top;
  }

  thead th {
    color: var(--text-muted);
    font-weight: 500;
    background: var(--bg-toolbar);
    white-space: nowrap;
  }

  tbody th[scope='row'] {
    color: var(--text-bright);
    font-weight: 500;
    white-space: nowrap;
  }

  .loses {
    color: var(--text-faint);
  }

  tbody tr:last-child th,
  tbody tr:last-child td {
    border-bottom: 0;
  }

  .method,
  .fine {
    color: var(--text-muted);
    font-size: var(--step--1);
  }

  .fine {
    margin-top: var(--space-md);
  }
</style>
