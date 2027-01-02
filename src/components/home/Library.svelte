<script lang="ts">
  import type { MetricId, View } from '$data/benchmarks'
  import BenchChart from '$components/bench/BenchChart.svelte'
  import BenchScope from '$components/bench/BenchScope.svelte'
  import BenchSwitch from '$components/bench/BenchSwitch.svelte'
  import BenchTable from '$components/bench/BenchTable.svelte'
  import { count, driveOf, DRIVES, headline, METRICS, metricsFor, place, rox, SYSTEM_NAMES, value, viewKey, VIEWS } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight, Info } from '@lucide/svelte'

  const { t, href, info } = i18n()

  const num = info.htmlLang
  const tiles = METRICS.filter(metric => metric.tile)

  // The second sentence of a tile's note: how its figure was taken.
  function detail(view: View, metric: MetricId): string {
    if (metric === 'memory')
      return view.system === 'linux' ? 'benchmark-how.memory-linux' : 'benchmark-how.memory-windows'

    return metric === 'import' ? 'benchmark-how.import' : 'benchmark-how.launches'
  }

  function where(view: View): string {
    return t('benchmark-where', {
      library: t(DRIVES[view.storage].long, { tracks: count(num, view.size) }),
      system: SYSTEM_NAMES[view.system],
    })
  }
</script>

{#snippet onward()}
  <a class="onward plain" href={href('/benchmarks')}>
    {t('benchmark-more')}
    <ArrowUpRight size={16} aria-hidden="true" />
  </a>
{/snippet}

<section id="library">
  <BenchScope>
    <div class="copy">
      <h2>{t('home-library')}</h2>
      <p class="lede">{t('home-library.lede')}</p>

      <div class="pick">
        <div class="switches">
          <BenchSwitch />
        </div>

        <!-- Turns each tile below over to the note on how its figure was measured. -->
        <div class="how">
          <input type="checkbox" name="bench-how" id="bench-how" aria-label={t('benchmark-how')} />
          <label for="bench-how" title={t('benchmark-how')}>
            <Info size={19} aria-hidden="true" />
          </label>
        </div>
      </div>

      <!-- Which figure the panel ranks by. The tiles and the table's cells are its labels. -->
      <fieldset class="visually-hidden">
        <legend>{t('benchmark-figure')}</legend>
        <input type="radio" name="bench-metric" id="bench-metric-all" value="all" aria-label={t('benchmark-all')} checked />
        {#each METRICS as metric (metric.id)}
          <input type="radio" name="bench-metric" id="bench-metric-{metric.id}" value={metric.id} aria-label={t(metric.key)} />
        {/each}
      </fieldset>

      <div class="bench-stack figures">
        {#each VIEWS as view (viewKey(view))}
          {@const mine = rox(view)}
          <div class="bench-pane tiles" data-system={view.system} data-size={view.size} data-storage={driveOf(view)}>
            {#each tiles as metric, at (metric.id)}
              {@const big = headline(num, metric.id, value(mine, metric.id))}
              <label class="tile" for="bench-metric-{metric.id}" data-tile={metric.id} style:--i={at}>
                <span class="fig">
                  <span data-count={big.amount} data-digits={big.digits}>{big.value}</span><span class="unit">{big.unit}</span>
                </span>
                <span class="what">{t(metric.key)}</span>
                <span class="rank">{t('benchmark-rank', place(mine, metric.id))}</span>
                <span class="note">
                  <strong>{t(metric.key)}</strong>
                  <span>{t(metric.sub)} <small>{t(detail(view, metric.id))}</small></span>
                </span>
              </label>
            {/each}
          </div>
        {/each}
      </div>
    </div>

    <div class="chart">
      <div class="bench-stack">
        {#each VIEWS as view (viewKey(view))}
          <div class="bench-pane" data-system={view.system} data-size={view.size} data-storage={driveOf(view)} data-metric="all">
            <div class="head">
              <h3>{t('benchmark-all')}</h3>
              {@render onward()}
            </div>
            <p class="sub">{where(view)} {t('benchmark-all.sub')}</p>
            <BenchTable {view} pick star />
          </div>

          {#each metricsFor(view.system) as metric (metric.id)}
            <div class="bench-pane" data-system={view.system} data-size={view.size} data-storage={driveOf(view)} data-metric={metric.id}>
              <div class="head">
                <h3>{t(metric.key)}</h3>
                <label class="back" for="bench-metric-all">{t('benchmark-all.back')}</label>
                {@render onward()}
              </div>
              <p class="sub">{t(metric.sub)} {where(view)}</p>
              <BenchChart {view} metric={metric.id} name="{t(metric.key)}: {where(view)}" />
            </div>
          {/each}
        {/each}
      </div>
    </div>
  </BenchScope>
</section>

<style>
  section {
    display: grid;
    grid-template-columns: 44fr 50fr;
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

  /* Both columns end on one line: the tiles and the rows take up whatever
     height is left over. */
  .copy,
  .chart {
    display: flex;
    flex-direction: column;
    min-width: 0;
  }

  .copy {
    position: relative;
  }

  .lede {
    max-width: 44ch;
    margin-block: 1.15em;
    color: var(--text);
    font-size: clamp(17px, 1.24vw, 23px);
  }

  .pick {
    container: bench-pick / inline-size;
    display: flex;
    align-items: flex-start;
    gap: 10px;
  }

  /* The switches wrap among themselves, so the button beside them never ends
     up on a line of its own. */
  .switches {
    flex: 1;
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
  }

  /* How the figures were measured. The button beside the switches swaps the
     tiles for the notes, so it's a checkbox the way the switches are radios. */
  .how {
    margin-top: 2px;
  }

  /* Not display: none, so it stays focusable by keyboard. */
  .how input {
    position: absolute;
    width: 1px;
    height: 1px;
    opacity: 0;
    pointer-events: none;
  }

  .how label {
    display: grid;
    place-items: center;
    width: 34px;
    height: 34px;
    border-radius: 50%;
    color: var(--text-muted);
    cursor: pointer;
    transition: color 0.15s, background 0.15s;
  }

  .how label:hover {
    background: color-mix(in srgb, var(--text) 8%, transparent);
    color: var(--text);
  }

  .how input:checked + label {
    background: var(--accent);
    color: var(--text-on-accent);
  }

  .how input:focus-visible + label {
    outline: 2px solid var(--accent);
    outline-offset: 2px;
  }

  .figures {
    flex: 1;
    margin-top: 18px;
  }

  .tiles {
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-auto-rows: 1fr;
    gap: 10px;
  }

  .tile {
    position: relative;
    overflow: hidden;
    display: grid;
    align-content: start;
    gap: 0.25em;
    padding: 1em 1.1em 0.9em;
    border: 1px solid var(--border);
    border-radius: var(--preview-radius, 10px);
    background: var(--bg-panel);
    cursor: pointer;
    transition: border-color 0.15s, background 0.15s;
  }

  .tile:hover {
    border-color: var(--gridline);
  }

  .fig {
    display: flex;
    align-items: baseline;
    gap: 0.18em;
    color: var(--text-bright);
    font: 760 clamp(34px, 3.6vw, 70px) / 1 var(--font-display);
    font-variation-settings: 'wdth' 78;
    font-variant-numeric: tabular-nums;
    letter-spacing: -0.05em;
  }

  .fig .unit {
    color: var(--text-muted);
    font-size: 0.36em;
    font-weight: 600;
    letter-spacing: -0.02em;
  }

  .what {
    color: var(--text);
    font-size: clamp(14px, 1.05vw, 18px);
    font-weight: 500;
  }

  .rank {
    color: var(--text-muted);
    font: 400 clamp(11px, 0.8vw, 14px) var(--font-mono);
    font-variation-settings: 'wdth' 100;
    white-space: nowrap;
  }

  /* A tile's note lies over its figure, so the tile keeps the size the figure
     gave it and nothing around it moves. */
  .note {
    position: absolute;
    inset: 0;
    display: none;
    align-content: start;
    gap: 0.3em;
    padding: 1em 1.1em 0.9em;
    container-type: inline-size;
    color: var(--text);
    font-size: clamp(12px, 0.88vw, 15px);
    line-height: 1.38;
  }

  .note strong {
    color: var(--text-bright);
    font-size: clamp(14px, 1.05vw, 18px);
    font-weight: 600;
    line-height: 1.25;
  }

  .note small {
    color: var(--text-muted);
    font-size: inherit;
  }

  /* A narrow tile has room for what the figure is and no more. */
  @container (max-width: 170px) {
    .note small {
      display: none;
    }
  }

  .copy:has(#bench-how:checked) .tile > :not(.note) {
    visibility: hidden;
  }

  .copy:has(#bench-how:checked) .note {
    display: grid;
  }

  @media (prefers-reduced-motion: no-preference) {
    .copy:has(#bench-how:checked) .note > * {
      animation: rise 0.4s cubic-bezier(0.2, 0.8, 0.2, 1) both;
      animation-delay: calc(var(--i) * 45ms);
    }
  }

  @keyframes rise {
    from {
      opacity: 0;
      translate: 0 8px;
    }
  }

  /* The tile of the figure the panel is ranked by. */
  section:has(#bench-metric-window:checked) [data-tile='window'],
  section:has(#bench-metric-loaded:checked) [data-tile='loaded'],
  section:has(#bench-metric-memory:checked) [data-tile='memory'],
  section:has(#bench-metric-import:checked) [data-tile='import'] {
    border-color: var(--accent);
    background: var(--bg-tint);
  }

  section:has(#bench-metric-window:checked) [data-tile='window'] .fig,
  section:has(#bench-metric-loaded:checked) [data-tile='loaded'] .fig,
  section:has(#bench-metric-memory:checked) [data-tile='memory'] .fig,
  section:has(#bench-metric-import:checked) [data-tile='import'] .fig {
    color: var(--accent-text);
  }

  /* Focus has to show on the tile, since the radio it belongs to is invisible. */
  section:has(#bench-metric-window:focus-visible) [data-tile='window'],
  section:has(#bench-metric-loaded:focus-visible) [data-tile='loaded'],
  section:has(#bench-metric-memory:focus-visible) [data-tile='memory'],
  section:has(#bench-metric-import:focus-visible) [data-tile='import'] {
    outline: 2px solid var(--accent);
    outline-offset: 3px;
  }

  .chart {
    padding-top: 0.5em;
  }

  .chart .bench-stack {
    flex: 1;
  }

  .chart .bench-pane {
    display: flex;
    flex-direction: column;
  }

  .head {
    display: flex;
    flex-wrap: wrap;
    align-items: baseline;
    gap: 0.2em 1.2em;
  }

  h3 {
    font: 700 clamp(22px, 1.9vw, 34px) / 1.1 var(--font-display);
    font-variation-settings: 'wdth' 82;
    letter-spacing: -0.04em;
  }

  .back,
  .onward {
    color: var(--accent-text);
    font-size: clamp(13px, 0.94vw, 16px);
    white-space: nowrap;
    cursor: pointer;
  }

  .back:hover,
  .onward:hover {
    text-decoration: underline;
    text-underline-offset: 0.2em;
  }

  .onward {
    display: inline-flex;
    align-items: center;
    gap: 0.25em;
    margin-left: auto;
  }

  .sub {
    margin: 0.45em 0 1.1em;
    color: var(--text-muted);
    font-size: clamp(13px, 0.94vw, 16px);
  }

  /* Each figure slams in on a slant behind a flash of the accent, once, when
     the section comes into view. After that a switch only changes the numbers. */
  @media (prefers-reduced-motion: no-preference) {
    :global(html.js) .figures:not(:global(.bench-seen)) .tile {
      opacity: 0;
    }

    .figures:global(.bench-seen:not(.bench-landed)) .tile {
      animation: land 0.52s cubic-bezier(0.2, 1.3, 0.3, 1) both;
      animation-delay: calc(var(--i) * 75ms);
    }

    .figures:global(.bench-seen:not(.bench-landed)) .tile::before {
      content: '';
      position: absolute;
      inset: -20% -10%;
      background: var(--accent);
      pointer-events: none;
      transform: skewX(-18deg) translateX(-115%);
      animation: slash 0.5s cubic-bezier(0.3, 0.7, 0.2, 1) both;
      animation-delay: calc(var(--i) * 75ms + 60ms);
    }
  }

  @keyframes land {
    0% {
      opacity: 0;
      transform: translateX(-34px) skewX(-14deg) scale(0.8);
    }

    60% {
      opacity: 1;
      transform: translateX(5px) skewX(-5deg) scale(1.05);
    }

    100% {
      opacity: 1;
      transform: none;
    }
  }

  @keyframes slash {
    0% {
      transform: skewX(-18deg) translateX(-115%);
      opacity: 0.95;
    }

    100% {
      transform: skewX(-18deg) translateX(115%);
      opacity: 0;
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
  }

  @media (max-width: 500px) {
    .fig {
      font-size: 9.5vw;
    }

    .pick,
    .switches {
      gap: 8px 6px;
    }
  }
</style>
