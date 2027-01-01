<script lang="ts">
  import type { MetricId, View } from '$data/benchmarks'
  import { count, DRIVES, field, metricsFor, SYSTEM_NAMES } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  const { view }: { view: View } = $props()

  const { t, info } = i18n()

  const library = $derived(t(DRIVES[view.storage].long, { tracks: count(info.htmlLang, view.size) }))
  const starred = $derived(field(view).some(row => row.leftOut))

  // What a figure's one-line description leaves out.
  const detail = $derived<Partial<Record<MetricId, string>>>({
    window: 'benchmark-sheet.launches',
    loaded: 'benchmark-sheet.launches',
    memory: view.system === 'linux' ? 'benchmark-sheet.memory-linux' : 'benchmark-sheet.memory-windows',
    idle: 'benchmark-sheet.idle',
    import: 'benchmark-sheet.import',
  })
</script>

<!-- How a view's figures were measured: the setup, then a line per figure. -->
<div class="sheet">
  <p class="setup">
    {t('benchmark-sheet', { system: SYSTEM_NAMES[view.system], library })}
  </p>
  <dl>
    {#each metricsFor(view.system) as metric, at (metric.id)}
      <div style:--i={at + 1}>
        <dt>{t(metric.key)}</dt>
        <dd>
          {t(metric.sub)}
          {#if detail[metric.id]}
            <span>{t(detail[metric.id]!)}</span>
          {/if}
        </dd>
      </div>
    {/each}
  </dl>
  {#if starred}
    <p class="star"><sup>*</sup> {t('benchmark-method.left-out')}</p>
  {/if}
</div>

<style>
  .sheet {
    display: grid;
    grid-template-rows: auto 1fr auto;
    font-size: clamp(13px, 0.94vw, 16px);
    line-height: 1.45;
  }

  .setup {
    padding: 0 0.3em 0.8em;
    color: var(--text);
  }

  /* The rows share out whatever height the tiles left over. */
  dl {
    display: grid;
    margin: 0;
    border-top: 1px solid var(--border);
  }

  dl > div {
    display: grid;
    grid-template-columns: minmax(6.2em, 8.4em) 1fr;
    align-items: center;
    gap: 1.2em;
    padding: 0.42em 0.3em;
    border-bottom: 1px solid var(--border);
  }

  dt {
    color: var(--text-bright);
    font-size: 1.08em;
    font-weight: 600;
  }

  dd {
    margin: 0;
    color: var(--text);
  }

  dd span {
    color: var(--text-muted);
  }

  .star {
    padding: 0.6em 0.3em 0;
    color: var(--text-muted);
  }

  @media (prefers-reduced-motion: no-preference) {
    .setup,
    dl > div,
    .star {
      animation: rise 0.42s cubic-bezier(0.2, 0.8, 0.2, 1) both;
      animation-delay: calc(var(--i, 0) * 45ms);
    }

    .star {
      --i: 7;
    }
  }

  @keyframes rise {
    from {
      opacity: 0;
      translate: 0 8px;
    }
  }

  @media (max-width: 500px) {
    dl > div {
      grid-template-columns: 1fr;
      gap: 0.15em;
    }
  }
</style>
