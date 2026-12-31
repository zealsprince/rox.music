<script lang="ts">
  import BenchMethod from '$components/bench/BenchMethod.svelte'
  import BenchScope from '$components/bench/BenchScope.svelte'
  import BenchSwitch from '$components/bench/BenchSwitch.svelte'
  import BenchTable from '$components/bench/BenchTable.svelte'
  import { SIZES, SYSTEMS } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight } from '@lucide/svelte'

  const { t, href } = i18n()

  const views = SYSTEMS.flatMap(system => SIZES.map(size => ({ system, size })))
</script>

<!-- The whole comparison for a page that only needs the table: both systems and both libraries. -->
<div class="wide">
  <BenchScope>
    <div class="pick">
      <BenchSwitch />
      <a class="onward plain" href={href('/benchmarks')}>
        {t('benchmark-more')}
        <ArrowUpRight size={16} aria-hidden="true" />
      </a>
    </div>

    <div class="bench-stack">
      {#each views as { system, size } (`${system}-${size}`)}
        <div class="bench-pane" data-system={system} data-size={size}>
          <BenchTable {system} {size} />
          <div class="method">
            <BenchMethod {system} {size} />
          </div>
        </div>
      {/each}
    </div>
  </BenchScope>
</div>

<style>
  .pick {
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
