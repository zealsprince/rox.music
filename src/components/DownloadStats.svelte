<script lang="ts">
  /**
   * The strip is shading and a tooltip, which a screen reader or a touch device
   * gets nothing from, so it is aria-hidden and the numbers sit beside it as text.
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

  const rows = PLATFORMS.flatMap((platform) => {
    const stats = strip.platforms.find(p => p.platform === platform.id)
    return stats ? [{ platform, stats }] : []
  })
</script>

<div class="chart">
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
    <div class="strips" aria-hidden="true">
      {#each rows as row (row.platform.id)}
        <div class="strip">
          {#each strip.buckets as bucket (bucket.key)}
            {@const count = bucket.byPlatform[row.platform.id]}
            <span
              class="seg"
              style="--fill: {fill(count, row.stats.peak)}%"
              title={strip.kind === 'week'
                ? t('stats-tip-week', { date: date(bucket.at), count })
                : t('stats-tip', { version: bucket.key, date: date(bucket.at), count })}
            ></span>
          {/each}
        </div>
      {/each}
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
    grid-auto-flow: column;
    grid-auto-columns: minmax(0.75rem, 1fr);
    gap: 1px;
  }

  .seg {
    background: color-mix(in srgb, var(--accent) var(--fill), var(--bg-root));
  }

  .seg:hover {
    background: var(--accent-hover);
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
