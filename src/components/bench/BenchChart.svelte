<script lang="ts">
  import type { Benchmark, MetricId, View } from '$data/benchmarks'
  import { count, gigabytes, label, parts, ranked, share, value } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    view: View
    metric: MetricId
    /** What the chart shows, for a screen reader. */
    name: string
  }

  const { view, metric, name }: Props = $props()

  const { t, info } = i18n()

  const num = info.htmlLang
  const rows = $derived(ranked(view, metric))

  // What it does at every start belongs with the two figures that pick it up.
  // Its import note shows on the import, and everywhere if it left tracks out.
  function notes(row: Benchmark): string[] {
    const keys = [
      (metric === 'loaded' || metric === 'idle') && row.launchNote,
      (row.leftOut || metric === 'import') && row.note,
    ]

    return keys.filter(key => typeof key === 'string').map(key => t(key))
  }
</script>

<div class="chart">
  <div class="rows" role="group" aria-label={name}>
    {#each rows as row, at (row.player)}
      <div class="row" class:self={row.self} style:--i={at}>
        <span class="place">{at + 1}</span>
        {#if row.url}
          <a class="who plain" href={row.url} rel="noreferrer">{row.player}{#if row.leftOut}<sup>*</sup>{/if}</a>
        {:else}
          <span class="who">{row.player}</span>
        {/if}
        <span class="track" aria-hidden="true"><i style:--value="{share(row, metric)}%"></i></span>
        <span class="figure">
          {#each parts(num, metric, value(row, metric)) as part, piece (piece)}
            <span class="value">{part.value}</span><span class="unit">{part.unit}</span>
          {/each}
        </span>
      </div>
    {/each}
  </div>

  <!-- The runs behind the row under the pointer, or rox's. One line, so the chart keeps its height. -->
  <div class="readout">
    {#each rows as row (row.player)}
      <div class="runs" class:self={row.self}>
        {#if metric === 'import'}
          <span class="fact">{row.player}</span>
          {#if view.system === 'linux' && row.importCpuSecs !== null}
            <span class="fact">{t('benchmark-cpu-time')} <b>{label(num, 'import', row.importCpuSecs)}</b></span>
          {/if}
          {#if row.importReadGb !== null}
            <span class="fact">{t('benchmark-read')} <b>{gigabytes(num, row.importReadGb)}</b></span>
          {/if}
          {#if row.tracksImported !== null}
            <span class="fact">{t('benchmark-tracks')} <b>{count(num, row.tracksImported)}</b></span>
          {/if}
        {:else}
          <span class="fact">
            {t('benchmark-launches', { player: row.player, count: row.launches.length })}
            {#each row.launches as launch, run (run)}
              <b>{label(num, metric, value(launch, metric))}</b>
            {/each}
          </span>
        {/if}
        {#if notes(row).length}
          <span class="note" title={notes(row).join(' ')}>{notes(row).join(' ')}</span>
        {/if}
      </div>
    {/each}
  </div>
</div>

<style>
  .chart {
    flex: 1;
    display: flex;
    flex-direction: column;
    min-width: 0;
  }

  /* The rows share out whatever height the chart is given. */
  .rows {
    flex: 1;
    display: grid;
    grid-auto-rows: 1fr;
    border-top: 1px solid var(--border);
  }

  .row {
    display: grid;
    grid-template-columns: 1.5em minmax(5.5em, 8.5em) 1fr minmax(5.2em, auto);
    align-items: center;
    gap: 0.9em;
    padding: 0.72em 0.5em;
    border-bottom: 1px solid var(--border);
    font-size: clamp(14px, 1.05vw, 18px);
  }

  .row:hover,
  .row:focus-within {
    background: color-mix(in srgb, var(--text) 6%, transparent);
  }

  .place {
    color: var(--text-muted);
    font: 300 0.8em var(--font-mono);
  }

  .who {
    overflow: hidden;
    color: var(--text);
    font-weight: 480;
    text-overflow: ellipsis;
    white-space: nowrap;
  }

  a.who {
    text-decoration: underline;
    text-decoration-color: var(--gridline);
    text-underline-offset: 0.2em;
  }

  a.who:hover {
    color: var(--accent-text);
  }

  .track {
    display: block;
    height: 10px;
    border-radius: 0 4px 4px 0;
    background: color-mix(in srgb, var(--text) 9%, transparent);
  }

  .track i {
    display: block;
    width: var(--value);
    height: 100%;
    border-radius: 0 4px 4px 0;
    background: var(--gridline);
    transform-origin: left;
  }

  .figure {
    color: var(--text-bright);
    font: 400 0.84em var(--font-mono);
    font-variation-settings: 'wdth' 100;
    letter-spacing: -0.02em;
    text-align: right;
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

  .row.self,
  .row.self:hover {
    background: var(--bg-tint);
  }

  .row.self .who {
    color: var(--accent-text);
    font-weight: 700;
  }

  .row.self .track i {
    background: var(--accent);
  }

  .row.self .figure {
    color: var(--accent-text);
    font-weight: 600;
  }

  .row.self .unit {
    color: inherit;
  }

  .readout {
    display: grid;
    margin-top: 0.9em;
    color: var(--text-muted);
    font-size: clamp(13px, 0.94vw, 16px);
  }

  .runs {
    grid-area: 1 / 1;
    display: flex;
    align-items: baseline;
    gap: 1.4em;
    min-width: 0;
    white-space: nowrap;
    visibility: hidden;
  }

  /* `inherit`, so a chart that is itself hidden keeps its readout hidden. */
  .rows:not(:has(.row:is(:hover, :focus-within))) + .readout > .self,
  .rows:has(.row:nth-child(1):is(:hover, :focus-within)) + .readout > :nth-child(1),
  .rows:has(.row:nth-child(2):is(:hover, :focus-within)) + .readout > :nth-child(2),
  .rows:has(.row:nth-child(3):is(:hover, :focus-within)) + .readout > :nth-child(3),
  .rows:has(.row:nth-child(4):is(:hover, :focus-within)) + .readout > :nth-child(4),
  .rows:has(.row:nth-child(5):is(:hover, :focus-within)) + .readout > :nth-child(5),
  .rows:has(.row:nth-child(6):is(:hover, :focus-within)) + .readout > :nth-child(6),
  .rows:has(.row:nth-child(7):is(:hover, :focus-within)) + .readout > :nth-child(7) {
    visibility: inherit;
  }

  .fact {
    display: flex;
    align-items: baseline;
    gap: 0.4em;
  }

  .fact b {
    padding: 0.12em 0.5em;
    border: 1px solid var(--border);
    border-radius: 5px;
    color: var(--text-bright);
    font: 300 0.86em var(--font-mono);
    font-variation-settings: 'wdth' 100;
  }

  .note {
    flex: 1 1 0;
    min-width: 0;
    overflow: hidden;
    color: var(--text);
    text-overflow: ellipsis;
  }

  /* The pop-in: each bar grows from the left once the chart is on screen. */
  @media (prefers-reduced-motion: no-preference) {
    :global(.bench-seen) .track i {
      animation: grow 0.7s cubic-bezier(0.2, 0.8, 0.2, 1) both;
      animation-delay: calc(var(--i) * 45ms);
    }
  }

  @keyframes grow {
    from {
      transform: scaleX(0);
    }
  }

  @media (max-width: 700px) {
    .runs {
      flex-wrap: wrap;
      gap: 0.4em 1.2em;
      white-space: normal;
    }

    .fact {
      flex-wrap: wrap;
    }

    .note {
      flex-basis: 100%;
      overflow: visible;
    }
  }

  @media (max-width: 500px) {
    .row {
      grid-template-columns: 1.2em minmax(4.5em, 6.5em) 1fr auto;
      gap: 0.6em;
    }
  }
</style>
