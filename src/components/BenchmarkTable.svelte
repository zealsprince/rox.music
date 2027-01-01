<script lang="ts">
  import type { System } from '$data/benchmarks'
  import BenchMethod from '$components/bench/BenchMethod.svelte'
  import BenchScope from '$components/bench/BenchScope.svelte'
  import BenchSwitch from '$components/bench/BenchSwitch.svelte'
  import BenchTable from '$components/bench/BenchTable.svelte'
  import { driveOf, viewKey, VIEWS } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight } from '@lucide/svelte'

  // Naming a system leaves out the others and the switch between them.
  const { system }: { system?: System } = $props()

  const { t, href } = i18n()

  const views = $derived(VIEWS.filter(view => !system || view.system === system))
</script>

<!-- The whole comparison for a page that only needs the table: every system, library size and drive. -->
<div class="wide">
  <BenchScope>
    <div class="pick">
      <BenchSwitch only={system} />
      <a class="onward plain" href={href('/benchmarks')}>
        {t('benchmark-more')}
        <ArrowUpRight size={16} aria-hidden="true" />
      </a>
    </div>

    <div class="bench-stack">
      {#each views as view (viewKey(view))}
        <div class="bench-pane" data-system={view.system} data-size={view.size} data-storage={driveOf(view)}>
          <BenchTable {view} />
          <div class="method">
            <BenchMethod {view} />
          </div>
        </div>
      {/each}
    </div>
  </BenchScope>
</div>

<style>
  .pick {
    container: bench-pick / inline-size;
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 10px;
    margin-bottom: var(--space-md);
  }

  .onward {
    display: inline-flex;
    align-items: center;
    gap: 0.25em;
    margin-left: auto;
    color: var(--accent-text);
    font-size: var(--step--1);
  }

  .onward:hover {
    text-decoration: underline;
    text-underline-offset: 0.2em;
  }

  .method {
    margin-top: var(--space-md);
    color: var(--text-muted);
    font-size: var(--step--1);
  }

  .method :global(p + p) {
    margin-top: 0.5em;
  }
</style>
