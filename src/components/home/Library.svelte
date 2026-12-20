<script lang="ts">
  import Rich from '$components/Rich.svelte'
  import { BENCHMARKS, cpuLabel, loadedPct, memoryLabel, memoryPct, secondsLabel } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight, Info } from '@lucide/svelte'

  const { t, href, info } = i18n()

  const num = info.htmlLang
  const rox = BENCHMARKS.find(row => row.self)!

  // The size of the library every player in the table was run against.
  const TRACKS = 50_000

  // A formatted label as its figure and the unit after it, so the unit can be
  // set lighter. Splits after the last digit, which holds for "0,5 %" too.
  function split(label: string): [string, string] {
    const end = Math.max(...[...'0123456789'].map(digit => label.lastIndexOf(digit))) + 1

    return [label.slice(0, end), label.slice(end)]
  }
</script>

{#snippet figure(label: string)}
  {@const [value, unit] = split(label)}
  <span class="value">{value}</span><span class="unit">{unit}</span>
{/snippet}

<section id="library">
  <div class="copy">
    <h2>{t('home-library')}</h2>
    <p>
      {t('home-library.body', {
        tracks: TRACKS,
        window: secondsLabel(num, rox.windowUpSecs!),
        loaded: secondsLabel(num, rox.loadedSecs!),
        memory: memoryLabel(num, rox),
      })}
    </p>
    <p>{t('home-library.scan')}</p>
    <a class="onward plain" href={href('/best-music-player')}>
      {t('home-library-more')}
      <ArrowUpRight size={17} aria-hidden="true" />
    </a>
  </div>

  <div class="chart">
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
                <a class="plain" href={row.url} rel="noreferrer">{row.player}</a>
              {:else}
                {row.player}
              {/if}
            </th>
            <td>
              {#if row.windowUpSecs === null}
                <span class="none">-</span>
              {:else}
                {@render figure(secondsLabel(num, row.windowUpSecs))}
              {/if}
            </td>
            <td>
              {#if row.loadedSecs === null}
                <span class="none">{t('benchmark-never-settles')}</span>
              {:else}
                {@render figure(secondsLabel(num, row.loadedSecs))}
              {/if}
              <i class:unsettled={row.loadedSecs === null} style:--value="{loadedPct(row)}%" aria-hidden="true"></i>
            </td>
            <td>
              {@render figure(memoryLabel(num, row))}
              <i style:--value="{memoryPct(row)}%" aria-hidden="true"></i>
            </td>
            <td>{@render figure(cpuLabel(num, row))}</td>
          </tr>
        {/each}
      </tbody>
    </table>

    <div class="method">
      <input id="method-open" class="visually-hidden" type="checkbox" />
      <label for="method-open">
        <Info size={15} aria-hidden="true" />
        {t('benchmark-how')}
      </label>
      <div class="notes">
        <p><Rich key="benchmark-method" /> {t('benchmark-no-reading')}</p>
        <p><Rich key="benchmark-method.deadbeef" /></p>
      </div>
    </div>
  </div>
</section>

<style>
  section {
    display: grid;
    grid-template-columns: 39fr 55fr;
    align-items: center;
    gap: 6%;
    padding: calc(clamp(68px, 7vw, 155px) + var(--blend, 0px)) var(--edge);
    background: var(--bg-root);
    color: var(--text-bright);
  }

  h2 {
    font: 720 min(4.4vw, 90px) / 1.03 var(--font-display);
    font-variation-settings: 'wdth' 82;
    letter-spacing: -0.055em;
    margin-left: -0.04em;
  }

  .copy p {
    max-width: 44ch;
    margin-block: 1.15em;
    color: var(--text);
    font-size: clamp(17px, 1.24vw, 23px);
  }

  .chart {
    min-width: 0;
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
    padding: 0.88em 0.54em;
    border-bottom: 1px solid var(--border);
    vertical-align: bottom;
  }

  thead th {
    color: var(--text);
    font-weight: 500;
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
  }

  tbody th a {
    color: inherit;
  }

  tbody th a:hover {
    text-decoration: underline;
    text-underline-offset: 4px;
  }

  /* Martian Mono ships as a variable face, wght 100 to 800 and wdth 75 to
     112.5. Its default width is the widest, so the figures are pulled in. */
  td {
    color: var(--text);
    font: 300 0.83em var(--font-mono);
    font-variation-settings: 'wdth' 100;
    letter-spacing: -0.02em;
    white-space: nowrap;
    vertical-align: middle;
  }

  .unit,
  .none {
    color: var(--text-muted);
    font-weight: 200;
  }

  .unit {
    margin-left: 0.1em;
    font-size: 0.86em;
  }

  td:nth-child(3),
  td:nth-child(4) {
    width: 23%;
  }

  /* The bar under a figure. The number above it is the accessible value. */
  i {
    display: block;
    height: 4px;
    margin-top: 0.46em;
    background: var(--border);
    opacity: 0.56;
  }

  i::before {
    content: '';
    display: block;
    height: 100%;
    background: linear-gradient(90deg, currentcolor var(--value), transparent var(--value));
  }

  /* No end time was recorded for this row. */
  .unsettled::before {
    background: repeating-linear-gradient(-45deg, currentcolor 0 1px, transparent 1px 4px);
  }

  /* Uncover every bar at the same speed. At 20x playback the longest
     load takes 1.6s, and each shorter one stops at its measured time. */
  @media (prefers-reduced-motion: no-preference) {
    :global(html.js) table:not(:global(.measured)) i::before {
      clip-path: inset(0 100% 0 0);
    }

    table:global(.measured) i::before {
      clip-path: inset(0);
      transition: clip-path 1.6s linear;
    }

    table:global(.measured) td:nth-child(4) i::before {
      transition-delay: 0.18s;
    }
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

  /* How the table was measured stays folded under it, so the section reads
     as the claim and its proof. A tap opens it, and with a mouse it floats
     over the table as a card while the label is hovered or focused. */
  .method {
    margin-top: 1.3em;
    font-size: clamp(13px, 0.94vw, 16px);
  }

  label {
    display: inline-flex;
    align-items: center;
    gap: 0.45em;
    color: var(--text-muted);
    cursor: pointer;
    transition: color 0.15s;
  }

  label:hover,
  #method-open:checked + label,
  #method-open:focus-visible + label {
    color: var(--text);
  }

  #method-open:focus-visible + label {
    outline: 2px solid var(--accent);
    outline-offset: 3px;
  }

  .notes {
    display: none;
  }

  #method-open:checked ~ .notes {
    display: block;
  }

  .notes p {
    max-width: 92ch;
    margin-top: 0.75em;
    color: var(--text);
  }

  .notes p :global(a) {
    color: inherit;
    text-decoration: underline;
    text-underline-offset: 3px;
  }

  @media (hover: hover) and (pointer: fine) {
    .method {
      position: relative;
    }

    /* Reaches up to the card, so the pointer can cross onto its link. */
    label {
      margin-top: -14px;
      padding-top: 14px;
    }

    .notes,
    #method-open:checked ~ .notes {
      display: block;
      position: absolute;
      z-index: 5;
      bottom: calc(100% - 4px);
      left: 0;
      right: 0;
      padding: 0.9em 1.1em 1.05em;
      border: 1px solid var(--border);
      border-radius: var(--preview-radius, 10px);
      background: var(--bg-elevated);
      box-shadow: 0 18px 50px rgb(0 0 0 / 0.28);
      opacity: 0;
      visibility: hidden;
      translate: 0 6px;
      transition: opacity 0.15s, translate 0.15s, visibility 0s 0.15s;
    }

    .method:is(:hover, :focus-within) .notes {
      opacity: 1;
      visibility: visible;
      translate: 0;
      transition: opacity 0.15s, translate 0.15s;
    }

    .notes p:first-of-type {
      margin-top: 0;
    }
  }

  @media (max-width: 950px) {
    section {
      grid-template-columns: 100%;
      gap: 30px;
      padding-block: calc(68px + var(--blend, 0px)) calc(54px + var(--blend, 0px));
    }

    h2 {
      font-size: min(9vw, 60px);
    }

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

    /* Long column names break mid-word before they push the table wider
       than the phone. */
    thead th {
      hyphens: auto;
      overflow-wrap: anywhere;
    }

    /* "Never settles" runs to three words in some languages. */
    td:nth-child(3) {
      width: 18%;
      white-space: normal;
    }
  }
</style>
