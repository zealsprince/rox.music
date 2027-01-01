<script lang="ts">
  import type { Metric, View } from '$data/benchmarks'
  import type { PageData } from './$types'
  import BenchChart from '$components/bench/BenchChart.svelte'
  import BenchScope from '$components/bench/BenchScope.svelte'
  import BenchSwitch from '$components/bench/BenchSwitch.svelte'
  import DownloadButton from '$components/DownloadButton.svelte'
  import PageHead from '$components/PageHead.svelte'
  import Rich from '$components/Rich.svelte'
  import { BENCHMARKS, bothDrives, count, CSV_RUNS, CSV_SUMMARY, driveOf, DRIVES, field, gigabytes, label, METRICS, place, ranked, SYSTEM_NAMES, SYSTEMS, value, viewKey, VIEWS } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t, info } = i18n()

  const TITLE = t('benchmarks-title')
  const num = info.htmlLang

  function where(view: View): string {
    return t('benchmark-where', {
      library: t(DRIVES[view.storage].long, { tracks: count(num, view.size) }),
      system: SYSTEM_NAMES[view.system],
    })
  }

  // rox's figure and the player beside it: the one behind when rox leads, the one ahead otherwise.
  function verdict(view: View, metric: Metric): string {
    const order = ranked(view, metric.id)
    const at = order.findIndex(row => row.self)
    const other = order[at === 0 ? 1 : at - 1]

    return t(at === 0 ? 'benchmarks-verdict-first' : 'benchmarks-verdict-behind', {
      value: label(num, metric.id, value(order[at], metric.id)),
      rank: t('benchmark-rank', place(order[at], metric.id)),
      player: other.player,
      other: label(num, metric.id, value(other, metric.id)),
    })
  }

  // Each player once with the version that was run, or once per system where the two differ.
  const ran = [...new Map(BENCHMARKS.filter(row => row.version).map(row => [`${row.player} ${row.system}`, row])).values()]
  const versions = ran
    .filter(row => row.system === ran.find(other => other.player === row.player && other.version === row.version)?.system)
    .map(row => ran.some(other => other.player === row.player && other.version !== row.version)
      ? `${row.player} (${SYSTEM_NAMES[row.system]}) ${row.version}`
      : `${row.player} ${row.version}`)
    .join(', ')

  // Which libraries went on which drive, said once when every system had both on both.
  const drives = SYSTEMS.every(bothDrives)
    ? t('benchmarks-method-drives.all')
    : SYSTEMS.map(system => t(bothDrives(system) ? 'benchmarks-method-drives.both' : 'benchmarks-method-drives.one', { system: SYSTEM_NAMES[system] })).join(' ')

  const fileName = (path: string): string => path.slice(path.lastIndexOf('/') + 1)
</script>

<PageHead key="benchmarks-title" breadcrumb={TITLE} release={data.release} />

<section class="shell narrow intro">
  <h1>{t('benchmarks-h1')}</h1>
  <p class="prose lede">{t('benchmarks-h1.lede')}</p>
</section>

<BenchScope>
  <!-- Stays in view down the page, since every chart under it follows these two. -->
  <div class="pick">
    <div class="shell"><BenchSwitch /></div>
  </div>

  {#each METRICS as metric, at (metric.id)}
    <section class="block" class:band={at % 2 === 1} data-only={metric.systems.length === 1 ? metric.systems[0] : undefined}>
      <div class="shell narrow">
        <h2>{t(metric.key)}</h2>
        <p class="prose">{t(metric.why)}</p>
        <div class="bench-stack">
          {#each VIEWS.filter(each => metric.systems.includes(each.system)) as view (viewKey(view))}
            <div class="bench-pane" data-system={view.system} data-size={view.size} data-storage={driveOf(view)}>
              <p class="verdict">{verdict(view, metric)}</p>
              <BenchChart {view} metric={metric.id} name="{t(metric.key)}: {where(view)}" />
            </div>
          {/each}
        </div>
      </div>
    </section>
  {/each}

  <section class="block band">
    <div class="shell narrow">
      <h2>{t('benchmarks-reads')}</h2>
      <p class="prose">{t('benchmarks-reads.body')}</p>
      <div class="bench-stack">
        {#each VIEWS as view (viewKey(view))}
          <div class="bench-pane" data-system={view.system} data-size={view.size} data-storage={driveOf(view)}>
            <div class="scroll">
              <table>
                <caption class="visually-hidden">{t('benchmarks-reads')}: {where(view)}</caption>
                <thead>
                  <tr>
                    <th scope="col">{t('benchmark-player')}</th>
                    <th scope="col">{t('benchmarks-reads.time')}</th>
                    {#if view.system === 'linux'}
                      <th scope="col">{t('benchmarks-reads.cpu')}</th>
                    {/if}
                    <th scope="col">{t('benchmarks-reads.read')}</th>
                    <th scope="col">{t('benchmarks-reads.tracks')}</th>
                  </tr>
                </thead>
                <tbody>
                  {#each field(view) as row (row.player)}
                    <tr class:self={row.self}>
                      <th scope="row">
                        {row.player}
                        {#if row.note}
                          <small>{t(row.note)}</small>
                        {/if}
                      </th>
                      <td>{label(num, 'import', row.importSecs)}</td>
                      {#if view.system === 'linux'}
                        <td>{row.importCpuSecs === null ? '-' : label(num, 'import', row.importCpuSecs)}</td>
                      {/if}
                      <td>{row.importReadGb === null ? '-' : gigabytes(num, row.importReadGb)}</td>
                      <td>{row.tracksImported === null ? '-' : count(num, row.tracksImported)}</td>
                    </tr>
                  {/each}
                </tbody>
              </table>
            </div>
          </div>
        {/each}
      </div>
    </div>
  </section>
</BenchScope>

<section class="shell narrow block">
  <h2>{t('benchmarks-method')}</h2>
  <ul class="ruled">
    <li><Rich key="benchmarks-method-machine" /></li>
    <li><Rich key="benchmarks-method-libraries" /></li>
    <li><Rich key="benchmarks-method-drives" /> {drives} {t('benchmarks-method-drives.linux')} {t('benchmarks-method-drives.windows')}</li>
    <li><Rich key="benchmarks-method-launches" /></li>
    <li><Rich key="benchmarks-method-imports" /></li>
    <li><Rich key="benchmarks-method-versions" args={{ versions }} /></li>
  </ul>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('benchmarks-data')}</h2>
    <ul class="ruled files">
      <li>
        <a href={CSV_SUMMARY} download>{fileName(CSV_SUMMARY)}</a>
        {t('benchmarks-data.summary')}
      </li>
      <li>
        <a href={CSV_RUNS} download>{fileName(CSV_RUNS)}</a>
        {t('benchmarks-data.runs')}
      </li>
    </ul>
  </div>
</section>

<section class="block band closer">
  <div class="shell narrow">
    <h2>{t('platform-closer')}</h2>
    <p class="prose">{t('platform-closer.body')}</p>
    <DownloadButton release={data.release} />
  </div>
</section>

<style>
  .pick {
    position: sticky;
    top: 0;
    z-index: 4;
    padding-block: 10px;
    border-bottom: 1px solid var(--border);
    background: var(--bg-root);
  }

  .pick .shell {
    container: bench-pick / inline-size;
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
  }

  /* A section's title sticks while its section scrolls. Here it has to stop
     under the bar, 60px tall, with the gap it keeps from the top elsewhere. */
  section.block:not(.closer) h2 {
    top: calc(60px + clamp(24px, 3vw, 56px));
  }

  .bench-stack {
    margin-top: var(--space-lg);
  }

  .verdict {
    margin-bottom: var(--space-md);
    color: var(--text-bright);
    font-weight: 500;
  }

  .scroll {
    overflow-x: auto;
  }

  table {
    width: 100%;
    border-collapse: collapse;
    font-size: clamp(13px, 1.02vw, 18px);
    line-height: 1.3;
    text-align: right;
  }

  th,
  td {
    padding: 0.8em 0.54em;
    border-bottom: 1px solid var(--border);
    vertical-align: top;
  }

  thead th {
    color: var(--text);
    font-weight: 500;
    vertical-align: bottom;
  }

  tr > :first-child {
    padding-left: 0.3em;
    text-align: left;
  }

  tbody th {
    color: var(--text);
    font-weight: 480;
  }

  small {
    display: block;
    max-width: 44ch;
    margin-top: 0.2em;
    color: var(--text-muted);
    font-size: 0.86em;
    font-weight: 400;
  }

  td {
    color: var(--text);
    font: 300 0.86em var(--font-mono);
    font-variation-settings: 'wdth' 100;
    letter-spacing: -0.02em;
    white-space: nowrap;
  }

  .self {
    background: var(--bg-tint);
    color: var(--accent-text);
  }

  .self th,
  .self td {
    color: inherit;
  }

  .self th {
    font-weight: 700;
  }

  .files a {
    display: block;
    color: var(--accent-text);
    font-family: var(--font-mono);
    font-size: 0.92em;
  }
</style>
