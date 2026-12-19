<script lang="ts">
  import Rich from '$components/Rich.svelte'
  import {
    BENCHMARKS,
    cpuLabel,
    loadedPct,
    memoryLabel,
    memoryPct,
    secondsLabel,
  } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    /** Append the DeaDBeeF footnote. */
    deadbeef?: boolean
    spaced?: boolean
  }

  const { deadbeef = false, spaced = false }: Props = $props()

  const { t, info } = i18n()

  const num = info.htmlLang
</script>

<div class="table-scroll">
  <table>
    <caption class="visually-hidden">{t('benchmark-caption')}</caption>
    <thead>
      <tr>
        <th scope="col">{t('benchmark-player')}</th>
        <th scope="col">{t('benchmark-window-up')}</th>
        <th scope="col">{t('benchmark-loaded')}</th>
        <th scope="col">{t('benchmark-memory')}</th>
        <th scope="col">{t('benchmark-idle-cpu')}</th>
      </tr>
    </thead>
    <tbody>
      {#each BENCHMARKS as row (row.player)}
        <tr class:self={row.self}>
          <th scope="row">
            {#if row.url}
              <a class="plain player" href={row.url} rel="noreferrer">{row.player}</a>
            {:else}
              {row.player}
            {/if}
          </th>
          <td>{row.windowUpSecs === null ? '-' : secondsLabel(num, row.windowUpSecs)}</td>
          <td class="bar-cell">
            <span class="value" class:unsettled={row.loadedSecs === null}>
              {row.loadedSecs === null
                ? t('benchmark-never-settles')
                : secondsLabel(num, row.loadedSecs)}
            </span>
            <!-- Presentation only: the number above is the accessible value, so a
                 screen reader reads one figure. -->
            <span class="track" aria-hidden="true">
              <span class="bar" style="--pct: {loadedPct(row)}%"></span>
            </span>
          </td>
          <td class="bar-cell">
            <span class="value">{memoryLabel(num, row)}</span>
            <span class="track" aria-hidden="true">
              <span class="bar" style="--pct: {memoryPct(row)}%"></span>
            </span>
          </td>
          <td>{cpuLabel(num, row)}</td>
        </tr>
      {/each}
    </tbody>
  </table>
</div>

<p class="method" class:spaced>
  <Rich key="benchmark-method" />
  {#if deadbeef}
    <Rich key="benchmark-method.deadbeef" />
  {/if}
</p>

<style>
  .table-scroll {
    margin-block: var(--space-lg) var(--space-sm);
    overflow-x: auto;
    border: var(--hairline) solid var(--border);
  }

  table {
    width: 100%;
    border-collapse: collapse;
    font-variant-numeric: tabular-nums;
    font-size: var(--step--1);
    white-space: nowrap;
  }

  th,
  td {
    text-align: right;
    padding: 0.6rem var(--space-md);
    border-bottom: var(--hairline) solid var(--border);
  }

  thead th {
    color: var(--text-muted);
    font-weight: 500;
    background: var(--bg-toolbar);
  }

  tbody th[scope='row'] {
    text-align: left;
    color: var(--text-bright);
    font-weight: 500;
  }

  .player {
    color: inherit;
    text-decoration: underline;
    text-decoration-color: var(--gridline);
    text-underline-offset: 0.2em;
  }

  .player:hover {
    color: var(--accent-text);
    text-decoration-color: currentcolor;
  }

  tbody tr:last-child th,
  tbody tr:last-child td {
    border-bottom: 0;
  }

  .bar-cell .value {
    display: block;
  }

  .track {
    display: block;
    height: 3px;
    margin-top: 0.35rem;
    background: var(--bg-control);
  }

  .bar {
    display: block;
    height: 100%;
    width: var(--pct);
    margin-left: auto;
    background: var(--gridline);
  }

  tr.self .bar {
    background: var(--accent);
  }

  .unsettled {
    color: var(--text-muted);
    font-style: italic;
  }

  tr.self {
    background: color-mix(in srgb, var(--accent) 12%, transparent);
  }

  tr.self th[scope='row'] {
    color: var(--accent-text);
    font-weight: 700;
  }

  .method {
    color: var(--text-muted);
    font-size: var(--step--1);
  }

  .method.spaced {
    margin-top: var(--space-md);
  }

  /* :global, because these links come out of {@html} and Svelte's scoping
     class never lands on them. */
  .method :global(a) {
    color: inherit;
    text-decoration: underline;
    text-decoration-color: var(--gridline);
    text-underline-offset: 0.2em;
  }

  .method :global(a:hover) {
    color: var(--accent-text);
  }
</style>
