<script lang="ts">
  import type { Benchmark } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight } from '@lucide/svelte'

  const { row }: { row: Benchmark } = $props()

  const { t } = i18n()

  // A build between releases is named with its commit, which is too long for
  // a row. The whole name is in the title, the method notes and the CSV.
  const version = $derived(row.version?.split(' (')[0])
</script>

<!--
  A player's name with the version that was measured. The name is text: the way
  out to the player's own site is the small arrow, so a visitor leaves on purpose.
-->
<span class="player">
  <span class="name">
    {row.player}{#if row.leftOut}<sup>*</sup>{/if}
    {#if row.url}
      <a class="plain" href={row.url} rel="noreferrer" aria-label={t('benchmark-site', { player: row.player })} title={t('benchmark-site', { player: row.player })}>
        <ArrowUpRight size={13} aria-hidden="true" />
      </a>
    {/if}
  </span>
  {#if version}
    <span class="version" title={row.version}>{version}</span>
  {/if}
</span>

<style>
  .player {
    display: inline-grid;
    gap: 0.15em;
    min-width: 0;
  }

  .name {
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

  .version {
    overflow: hidden;
    color: var(--text-muted);
    font: 300 0.72em var(--font-mono);
    font-variation-settings: 'wdth' 100;
    letter-spacing: -0.02em;
    text-overflow: ellipsis;
    white-space: nowrap;
  }
</style>
