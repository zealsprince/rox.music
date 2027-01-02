<script lang="ts">
  /**
   * The strip is shading and a tooltip, which a screen reader gets nothing from, so it is
   * aria-hidden and the totals sit beside it as text. A touch screen shows no tooltip either,
   * so a tapped bucket's line is drawn where the axis is.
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

  const tracks = $derived(cells
    .map(cell => cell.candidate ? 'minmax(0.25rem, 0.35fr)' : 'minmax(0.75rem, 1fr)')
    .join(' '))

  const rows = PLATFORMS.flatMap((platform) => {
    const stats = strip.platforms.find(p => p.platform === platform.id)
    return stats ? [{ platform, stats }] : []
  })
</script>

<div class="chart" style="--rows: {rows.length}">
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
      {#each rows as row (row.platform.id)}
        <div class="strip">
          {#each strip.buckets as bucket, index (bucket.key)}
            {@const count = bucket.byPlatform[row.platform.id]}
            <span
              class="seg"
              class:opens={cells[index].opens}
              style="--fill: {fill(count, row.stats.peak)}%"
              tabindex="-1"
              title={strip.kind === 'week'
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
    margin-left: 0.3rem;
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

  /* A tap focuses the bucket, and its tooltip's text takes the axis row until a tap elsewhere.
     The chart is the line's containing block, since nothing between the two is positioned, so
     the scroller neither clips it nor carries it along. */
  .seg:focus::after {
    content: attr(title);
    position: absolute;
    top: calc(var(--rows) * (var(--row) + var(--space-sm)));
    left: 0;
    right: 0;
    padding-top: 0.3rem;
    overflow: hidden;
    font-size: 0.75rem;
    line-height: 1;
    color: var(--text-bright);
    font-variant-numeric: tabular-nums;
    white-space: nowrap;
    text-overflow: ellipsis;
  }

  .strips:has(.seg:focus) .axis {
    visibility: hidden;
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
