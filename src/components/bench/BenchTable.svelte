<script lang="ts">
  import type { Benchmark, Metric, Size, System } from '$data/benchmarks'
  import { count, field, LIBRARIES, metricsFor, parts, share, SYSTEM_NAMES, value } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    system: System
    size: Size
    /** Each figure and column heading picks that figure on the home page. */
    pick?: boolean
  }

  const { system, size, pick = false }: Props = $props()

  const { t, info } = i18n()

  const num = info.htmlLang
  const metrics = $derived(metricsFor(system))
  const rows = $derived(field(system, size))

  // The columns long enough to read as a bar.
  const BARS = new Set(['loaded', 'memory', 'import'])
</script>

{#snippet figure(row: Benchmark, metric: Metric)}
  {#each parts(num, metric.id, value(row, metric.id)) as part, at (at)}
    <span class="value">{part.value}</span><span class="unit">{part.unit}</span>
  {/each}
  {#if BARS.has(metric.id)}
    <!-- Presentation only: the number above it is the accessible value. -->
    <i style:--value="{share(row, metric.id)}%" aria-hidden="true"></i>
  {/if}
{/snippet}

<div class="scroll">
  <table>
    <caption class="visually-hidden">
      {t('benchmark-caption', {
        system: SYSTEM_NAMES[system],
        library: t(LIBRARIES[size].long, { tracks: count(num, size) }),
      })}
    </caption>
    <thead>
      <tr>
        <th scope="col">{t('benchmark-player')}</th>
        {#each metrics as metric (metric.id)}
          <th scope="col">
            {#if pick}
              <label for="bench-metric-{metric.id}">{t(metric.key)}</label>
            {:else}
              {t(metric.key)}
            {/if}
          </th>
        {/each}
      </tr>
    </thead>
    <tbody>
      {#each rows as row (row.player)}
        <tr class:self={row.self}>
          <th scope="row">
            {#if row.url}
              <a class="plain" href={row.url} rel="noreferrer">{row.player}</a>
            {:else}
              {row.player}
            {/if}
            {#if row.leftOut}<sup>*</sup>{/if}
          </th>
          {#each metrics as metric (metric.id)}
            <td class:bar={BARS.has(metric.id)}>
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

<style>
  .scroll {
    flex: 1;
    overflow-x: auto;
  }

  table {
    width: 100%;
    height: 100%;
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

  thead th {
    color: var(--text);
    font-weight: 500;
    vertical-align: bottom;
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

  tbody th a {
    color: inherit;
    text-decoration: underline;
    text-decoration-color: var(--gridline);
    text-underline-offset: 0.2em;
  }

  tbody th a:hover {
    color: var(--accent-text);
  }

  /* Martian Mono ships as a variable face, wght 100 to 800 and wdth 75 to
     112.5. Its default width is the widest, so the figures are pulled in. */
  td {
    color: var(--text);
    font: 300 0.83em var(--font-mono);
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

  td.bar {
    width: 19%;
  }

  /* The bar under a figure. */
  i {
    display: block;
    height: 4px;
    margin-top: 0.46em;
    opacity: 0.56;
    background: linear-gradient(90deg, currentcolor var(--value), var(--border) var(--value));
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

  @media (max-width: 500px) {
    th,
    td {
      padding: 1em 0.23em;
    }

    td {
      font-size: 0.86em;
    }

    /* Long column names break mid-word before they push the table wider than the phone. */
    thead th {
      font-size: 0.88em;
      hyphens: auto;
      overflow-wrap: anywhere;
    }

    td.bar {
      width: auto;
    }
  }
</style>
