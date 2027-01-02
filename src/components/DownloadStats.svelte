<script lang="ts">
  /**
   * The strip is shading and a tooltip, which a screen reader gets nothing from, so it is
   * aria-hidden and the totals sit beside it as text. The tooltip is drawn here and not left to
   * `title`, which a touch screen never shows.
   */

  import type { Strip } from '$types/downloads'
  import PlatformIcon from '$components/PlatformIcon.svelte'
  import { PLATFORMS } from '$data/platforms'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    strip: Strip
  }

  const { strip }: Props = $props()

  const { t, info } = i18n()

  const date = (iso: string): string =>
    new Intl.DateTimeFormat(info.htmlLang, { dateStyle: 'medium', timeZone: 'UTC' })
      .format(new Date(iso))

  const number = (n: number): string => new Intl.NumberFormat(info.htmlLang).format(n)

  const FLOOR = 8

  const fill = (count: number, peak: number): number =>
    FLOOR + Math.round((count / peak) * (100 - FLOOR))

  const month = (iso: string): string =>
    new Intl.DateTimeFormat(info.htmlLang, { month: 'short', timeZone: 'UTC' }).format(new Date(iso))

  const major = (version: string): string => version.split('.')[0]

  /**
   * What the axis says under each bucket. Weeks get the month at its first week, and January is
   * the year instead. Releases get the version at a major's first release.
   */
  const cells = $derived.by(() => {
    const out = strip.buckets.map((bucket, index) => {
      const before = strip.buckets[index - 1]

      if (strip.kind === 'week') {
        const starts = !before || before.at.slice(0, 7) !== bucket.at.slice(0, 7)
        const january = bucket.at.slice(5, 7) === '01'

        return {
          label: starts ? (january ? bucket.at.slice(0, 4) : month(bucket.at)) : '',
          candidate: false,
          opens: false,
        }
      }

      return {
        label: /^\d+\.0\.0$/.test(bucket.key) ? bucket.key.slice(0, -2) : '',
        // A candidate is a release few people are meant to take, so it gets a sliver.
        candidate: bucket.key.includes('-'),
        // The first release of a major is often its candidate, so the gap goes ahead of that.
        opens: !!before && major(before.key) !== major(bucket.key),
      }
    })

    // The oldest month is a partial one. Its label goes when the next month's would run into it.
    const second = out.findIndex((cell, index) => index > 0 && cell.label)
    if (strip.kind === 'week' && second > 0 && second < 3)
      out[0].label = ''

    return out
  })

  // The gap ahead of a major comes out of its first bucket's track, so that track is wider by
  // the gap. Without it a candidate at its narrowest had no width left.
  const GAP = 0.3

  const tracks = $derived(cells
    .map((cell) => {
      const narrowest = (cell.candidate ? 0.25 : 0.75) + (cell.opens ? GAP : 0)

      return `minmax(${narrowest}rem, ${cell.candidate ? 0.35 : 1}fr)`
    })
    .join(' '))

  const rows = PLATFORMS.flatMap((platform) => {
    const stats = strip.platforms.find(p => p.platform === platform.id)
    return stats ? [{ platform, stats }] : []
  })
</script>

<div class="chart" style="--gap: {GAP}rem">
  <div class="names">
    {#each rows as row (row.platform.id)}
      <span class="name">
        <PlatformIcon platform={row.platform.id} size={17} />
        {row.platform.label}
      </span>
    {/each}
  </div>

  <!-- row-reverse makes the scroller open on its far end, where the newest
       bucket is. -->
  <div class="scroller">
    <div class="strips" style="--tracks: {tracks}" aria-hidden="true">
      {#each rows as row, at (row.platform.id)}
        <div class="strip" style="--at: {at}">
          {#each strip.buckets as bucket, index (bucket.key)}
            {@const count = bucket.byPlatform[row.platform.id]}
            <span
              class="seg"
              class:opens={cells[index].opens}
              style="--fill: {fill(count, row.stats.peak)}%"
              tabindex="-1"
              data-tip={strip.kind === 'week'
                ? t('stats-tip-week', { date: date(bucket.at), count })
                : t('stats-tip', { version: bucket.key, date: date(bucket.at), count })}
            ></span>
          {/each}
        </div>
      {/each}

      <div class="strip axis">
        {#each cells as cell, index (index)}
          <span class="tick" class:opens={cell.opens} data-left={cells.length - index}>
            {#if cell.label}<span>{cell.label}</span>{/if}
          </span>
        {/each}
      </div>
    </div>
  </div>

  <div class="totals">
    {#each rows as row (row.platform.id)}
      <span class="total">{number(row.stats.total)}</span>
    {/each}
  </div>
</div>

<style>
  .chart {
    --row: 1.6rem;

    position: relative;
    display: grid;
    grid-template-columns: auto minmax(0, 1fr) auto;
    column-gap: var(--space-md);
    align-items: start;
  }

  .names,
  .totals,
  .strips {
    display: grid;
    grid-auto-rows: var(--row);
    row-gap: var(--space-sm);
  }

  @media (min-width: 40rem) {
    .chart {
      grid-template-columns: 7.5rem minmax(0, 1fr) auto;
    }
  }

  .name {
    display: flex;
    align-items: center;
    gap: 0.45rem;
    font-size: var(--step--1);
    color: var(--text-bright);
    white-space: nowrap;
  }

  .scroller {
    display: flex;
    flex-direction: row-reverse;
    overflow-x: auto;
  }

  .strips {
    flex: none;
    width: max-content;
    min-width: 100%;
  }

  .strip {
    display: grid;
    grid-template-columns: var(--tracks);
    gap: 1px;
  }

  .opens {
    margin-left: var(--gap);
  }

  .axis {
    height: 1.1rem;
    font-size: 0.7rem;
    line-height: 1;
    color: var(--text-muted);
    white-space: nowrap;
  }

  .tick {
    position: relative;
  }

  .tick > span {
    position: absolute;
    top: 0;
    left: 0;
    padding: 0.35rem 0 0 0.3rem;
    border-left: var(--hairline) solid var(--border-light);
  }

  /* A label runs rightward from its tick, and past the strip's end it would make the strip
     scroll. Under the last two buckets it only shows where the buckets are wide enough to
     hold it. */
  .tick[data-left='1'],
  .tick[data-left='2'] {
    container-type: inline-size;
  }

  .tick[data-left='1'] > span,
  .tick[data-left='2'] > span {
    display: none;
  }

  @container (min-width: 3.5rem) {
    .tick[data-left='1'] > span {
      display: block;
    }
  }

  @container (min-width: 1.75rem) {
    .tick[data-left='2'] > span {
      display: block;
    }
  }

  .seg {
    background: color-mix(in srgb, var(--accent) var(--fill), var(--bg-root));
  }

  .seg:hover,
  .seg:focus {
    background: var(--accent-hover);
    outline: none;
  }

  /* A bucket's tooltip, above its row. The chart is its containing block, since nothing between
     the two is positioned, so the scroller doesn't clip it. Where the browser can't anchor it to
     the bucket it sits over the middle of the chart. */
  .seg::after {
    position: absolute;
    top: calc(var(--at) * (var(--row) + var(--space-sm)) - 0.35rem);
    left: 0;
    right: 0;
    width: fit-content;
    max-width: 100%;
    margin-inline: auto;
    translate: 0 -100%;
    z-index: 1;
    padding: 0.3rem 0.5rem;
    border: var(--hairline) solid var(--border);
    border-radius: var(--download-radius);
    background: var(--bg-panel);
    color: var(--text-bright);
    font-size: 0.75rem;
    line-height: 1.2;
    font-variant-numeric: tabular-nums;
    text-align: center;
    text-wrap: balance;
    pointer-events: none;
  }

  /* A pointer shows it on hover. A touch screen has none, and a tap focuses the bucket, which
     lasts until a tap elsewhere. One of the two at a time, so only one tooltip is up. */
  @media (hover: hover) {
    .seg:hover {
      anchor-name: --bucket;
    }

    .seg:hover::after {
      content: attr(data-tip);
    }
  }

  @media (hover: none) {
    .seg:focus {
      anchor-name: --bucket;
    }

    .seg:focus::after {
      content: attr(data-tip);
    }
  }

  /* Centred over the bucket, and shifted to stay inside the chart at either end. */
  @supports (anchor-name: --bucket) {
    .seg::after {
      position-anchor: --bucket;
      position-visibility: anchors-visible;
      top: auto;
      bottom: calc(anchor(top) + 0.35rem);
      margin-inline: 0;
      justify-self: anchor-center;
      translate: none;
    }
  }

  .total {
    display: flex;
    align-items: center;
    justify-content: flex-end;
    font-size: var(--step--1);
    font-variant-numeric: tabular-nums;
    color: var(--text-secondary);
    white-space: nowrap;
  }
</style>
