<script lang="ts">
  import type { Benchmark, Metric, View } from '$data/benchmarks'
  import BenchPlayer from '$components/bench/BenchPlayer.svelte'
  import { count, DRIVES, field, metricsFor, parts, rox, share, SYSTEM_NAMES, value } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    view: View
    /** Each figure and column heading picks that figure on the home page. */
    pick?: boolean
    /** Explains the star under the table, where nothing else on the page does. */
    star?: boolean
  }

  const { view, pick = false, star = false }: Props = $props()

  const { t, info } = i18n()

  const num = info.htmlLang
  const metrics = $derived(metricsFor(view.system))
  const rows = $derived(field(view))
  const mine = $derived(rox(view))

  // Every figure is better when it's lower.
  function ahead(row: Benchmark, metric: Metric): boolean {
    return !row.self && value(row, metric.id) < value(mine, metric.id)
  }

  const someAhead = $derived(rows.some(row => metrics.some(metric => ahead(row, metric))))
  const starred = $derived(star && rows.some(row => row.leftOut))

  // The columns long enough to read as a bar.
  const BARS = new Set(['loaded', 'memory', 'import'])

  // How a phone shares its width between the figures. The import is the
  // longest one and the two without a bar are the shortest.
  const SHARE: Record<string, number> = { window: 0.8, loaded: 1, memory: 1, idle: 0.8, import: 1.35 }
  const columns = $derived(metrics.map(metric => `${SHARE[metric.id] ?? 1}fr`).join(' '))

  // The same columns on a wider screen: a bar gets a fixed share of the width,
  // and the names and the figures without one split what's left.
  const tracks = $derived(['auto', ...metrics.map(metric => BARS.has(metric.id) ? 'minmax(min-content, 19%)' : 'auto')].join(' '))
</script>

{#snippet figure(row: Benchmark, metric: Metric)}
  {#each parts(num, metric.id, value(row, metric.id)) as part, at (at)}
    <span class="value">{part.value}</span><span class="unit">{part.unit}</span>
  {/each}
  {#if ahead(row, metric)}
    <span class="visually-hidden">{t('benchmark-ahead')}</span>
  {/if}
  {#if BARS.has(metric.id)}
    <!-- Presentation only: the number above it is the accessible value. -->
    <i style:--value="{share(row, metric.id)}%" aria-hidden="true"></i>
  {/if}
{/snippet}

<div class="scroll">
  <!-- The roles are spelled out because the rows are laid out as a grid, and
       Safari forgets a table is one once its display changes. -->
  <!-- svelte-ignore a11y_no_redundant_roles -->
  <table role="table" style:--columns={columns} style:--tracks={tracks}>
    <caption class="visually-hidden">
      {t('benchmark-caption', {
        system: SYSTEM_NAMES[view.system],
        library: t(DRIVES[view.storage].long, { tracks: count(num, view.size) }),
      })}
    </caption>
    <thead role="rowgroup">
      <tr role="row">
        <th scope="col" role="columnheader">{t('benchmark-player')}</th>
        {#each metrics as metric (metric.id)}
          <th scope="col" role="columnheader">
            {#if pick}
              <label for="bench-metric-{metric.id}">{t(metric.key)}</label>
            {:else}
              {t(metric.key)}
            {/if}
          </th>
        {/each}
      </tr>
    </thead>
    <tbody role="rowgroup">
      {#each rows as row (row.player)}
        <tr class:self={row.self} role="row">
          <th scope="row" role="rowheader">
            <BenchPlayer {row} />
          </th>
          {#each metrics as metric (metric.id)}
            <td class:bar={BARS.has(metric.id)} class:ahead={ahead(row, metric)} title={ahead(row, metric) ? t('benchmark-ahead') : undefined} role="cell">
              {#if pick}
                <label for="bench-metric-{metric.id}">{@render figure(row, metric)}</label>
              {:else}
                {@render figure(row, metric)}
              {/if}
            </td>
          {/each}
        </tr>
      {/each}
    </tbody>
  </table>
</div>
{#if someAhead || starred}
  <p class="key">
    {#if someAhead}
      <span>{t('benchmark-ahead.key')}</span>
    {/if}
    {#if starred}
      <span><sup>*</sup> {t('benchmark-method.left-out')}</span>
    {/if}
  </p>
{/if}

<style>
  /* A grid, so the table fills whatever height the pane gives it without a
     percentage to resolve. */
  .scroll {
    flex: 1;
    display: grid;
    overflow-x: auto;
  }

  table {
    width: 100%;
    border-collapse: collapse;
    font-size: clamp(12px, 1.06vw, 19px);
    line-height: 1.25;
    text-align: right;
  }

  th,
  td {
    position: relative;
    padding: 0.88em 0.54em;
    border-bottom: 1px solid var(--border);
    vertical-align: middle;
  }

  /* A name that needs two lines splits evenly, and between phrases in Japanese. */
  thead th {
    color: var(--text);
    font-weight: 500;
    vertical-align: bottom;
    text-wrap: balance;
    word-break: auto-phrase;
  }

  tr > :first-child {
    padding-left: 0.3em;
    text-align: left;
  }

  tr > :last-child {
    padding-right: 0.3em;
  }

  tbody th {
    color: var(--text);
    font-weight: 480;
    white-space: nowrap;
  }

  /* Martian Mono ships as a variable face, wght 100 to 800 and wdth 75 to
     112.5. Its default width is the widest, so the figures are pulled in. */
  td {
    color: var(--text);
    font: 200 0.83em var(--font-mono);
    font-variation-settings: 'wdth' 100;
    letter-spacing: -0.02em;
    white-space: nowrap;
  }

  .unit {
    margin-left: 0.14em;
    color: var(--text-muted);
    font-size: 0.86em;
    font-weight: 200;
  }

  .unit + .value {
    margin-left: 0.35em;
  }

  /* A table stretched past its rows hands out the extra height by rules that
     differ between browsers: Chromium gives it to the body rows, and Firefox
     to the header row as well. Laid out as a grid, the body rows share it
     evenly everywhere, and a subgrid keeps every row on the table's columns. */
  @media (min-width: 501px) {
    @supports (grid-template-columns: subgrid) {
      table {
        display: grid;
        grid-template-columns: var(--tracks);
        grid-template-rows: auto 1fr;
      }

      thead,
      tbody,
      tr {
        display: grid;
        grid-template-columns: subgrid;
        grid-column: 1 / -1;
      }

      tbody {
        grid-auto-rows: 1fr;
      }

      th,
      td {
        align-content: center;
      }

      thead th {
        align-content: end;
      }
    }
  }

  /* The bar under a figure: a track, and the figure's share of it on top. */
  i {
    display: block;
    height: 4px;
    margin-top: 0.46em;
    opacity: 0.56;
    background: var(--border);
  }

  i::before {
    content: '';
    display: block;
    height: 100%;
    background: linear-gradient(90deg, currentcolor var(--value), transparent var(--value));
  }

  /* Every bar is uncovered at the same speed when the table comes on screen,
     so a shorter one stops sooner. */
  @media (prefers-reduced-motion: no-preference) {
    :global(html.js .bench-stack:not(.bench-seen)) i::before {
      clip-path: inset(0 100% 0 0);
    }

    :global(.bench-seen) i::before {
      animation: uncover 1.2s linear both;
    }
  }

  @keyframes uncover {
    from {
      clip-path: inset(0 100% 0 0);
    }

    to {
      clip-path: inset(0);
    }
  }

  /* The label covers its whole cell, so the figure is one large target. */
  label {
    cursor: pointer;
  }

  td label::after {
    content: '';
    position: absolute;
    inset: 0;
  }

  td:has(label):hover {
    background: color-mix(in srgb, var(--text) 7%, transparent);
  }

  thead label:hover {
    color: var(--accent-text);
  }

  /* A figure that beats rox's in the same column. */
  .ahead {
    color: var(--text-bright);
    font-weight: 700;
  }

  .ahead i {
    opacity: 0.9;
  }

  .key {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    gap: 0.2em 1.6em;
    margin-top: 0.8em;
    color: var(--text-muted);
    font-size: clamp(12px, 0.86vw, 15px);
  }

  .self {
    background: var(--bg-tint);
    color: var(--accent-text);
  }

  .self i {
    opacity: 1;
  }

  .self th,
  .self td {
    color: inherit;
  }

  .self th {
    font-weight: 700;
  }

  .self .value {
    font-weight: 560;
  }

  .self .unit {
    color: inherit;
    font-weight: 300;
  }

  @media (max-width: 950px) {
    table {
      font-size: clamp(11px, 3vw, 16px);
    }
  }

  /* A phone has no room for a column of names. Each player's name gets a line
     of its own and the figures share the full width under it. */
  @media (max-width: 500px) {
    table {
      font-size: 13px;
    }

    table {
      display: flex;
      flex-direction: column;
    }

    thead {
      display: block;
    }

    /* The rows still share the height a longer table next to this one takes. */
    tbody {
      flex: 1;
      display: grid;
      grid-auto-rows: 1fr;
    }

    tr {
      display: grid;
      grid-template-columns: var(--columns);
      align-content: center;
      border-bottom: 1px solid var(--border);
    }

    th,
    td {
      padding: 0.25em 0.3em 0.7em;
      border-bottom: 0;
    }

    tbody th {
      grid-column: 1 / -1;
      padding: 0.65em 0.3em 0;
    }

    /* Still read out as the first column's name. */
    thead th:first-child {
      position: absolute;
      overflow: hidden;
      width: 1px;
      height: 1px;
      padding: 0;
      clip-path: inset(50%);
      white-space: nowrap;
    }

    thead th {
      align-self: end;
      padding-top: 0.8em;
      font-size: 0.82em;
      line-height: 1.2;
    }
  }
</style>
