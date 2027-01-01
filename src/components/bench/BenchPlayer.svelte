<script lang="ts">
  import type { Benchmark } from '$data/benchmarks'
  import { named } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight } from '@lucide/svelte'

  const { row }: { row: Benchmark } = $props()

  const { t } = i18n()
</script>

<!--
  A player's name, with the version that was measured in its hover. The name is
  text: the way out to the player's own site is the small arrow, so a visitor
  leaves on purpose.
-->
<span class="player" title={named(row)}>
  {row.player}{#if row.leftOut}<sup>*</sup>{/if}
  {#if row.url}
    <a class="plain" href={row.url} rel="noreferrer" aria-label={t('benchmark-site', { player: row.player })} title={t('benchmark-site', { player: row.player })}>
      <ArrowUpRight size={13} aria-hidden="true" />
    </a>
  {/if}
</span>

<style>
  .player {
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }

  a {
    display: inline-block;
    margin-left: 0.1em;
    color: var(--text-muted);
    vertical-align: -0.1em;
  }

  a:hover {
    color: var(--accent-text);
  }
</style>
