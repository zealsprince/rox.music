<script lang="ts">
  import type { Snippet } from 'svelte'

  const { children }: { children: Snippet } = $props()
</script>

<!--
  The radios inside this pick a system, a library size, a drive and, on the
  home page, one figure. Every view of the benchmarks is in the markup, and the rules below
  show the one the radios name, so it works before any script runs.
-->
<div class="bench" data-bench>
  {@render children()}
</div>

<style>
  .bench {
    display: contents;
  }

  /* Every view of one panel shares a cell, so switching never moves the page. */
  .bench :global(.bench-stack) {
    display: grid;
  }

  .bench :global(.bench-pane) {
    grid-area: 1 / 1;
    min-width: 0;
  }

  /* A view is hidden while a radio for its system, size, drive or figure is
     there and unchecked. A page with no figure radios shows every figure. */
  .bench:has(:global(input[name='bench-system'][value='linux']:not(:checked))) :global(.bench-pane[data-system='linux']),
  .bench:has(:global(input[name='bench-system'][value='windows']:not(:checked))) :global(.bench-pane[data-system='windows']),
  .bench:has(:global(input[name='bench-size'][value='10000']:not(:checked))) :global(.bench-pane[data-size='10000']),
  .bench:has(:global(input[name='bench-size'][value='60000']:not(:checked))) :global(.bench-pane[data-size='60000']),
  .bench:has(:global(input[name='bench-storage'][value='ssd']:not(:checked))) :global(.bench-pane[data-storage='ssd']),
  .bench:has(:global(input[name='bench-storage'][value='hdd']:not(:checked))) :global(.bench-pane[data-storage='hdd']),
  .bench:has(:global(input[name='bench-metric'][value='all']:not(:checked))) :global(.bench-pane[data-metric='all']),
  .bench:has(:global(input[name='bench-metric'][value='window']:not(:checked))) :global(.bench-pane[data-metric='window']),
  .bench:has(:global(input[name='bench-metric'][value='loaded']:not(:checked))) :global(.bench-pane[data-metric='loaded']),
  .bench:has(:global(input[name='bench-metric'][value='memory']:not(:checked))) :global(.bench-pane[data-metric='memory']),
  .bench:has(:global(input[name='bench-metric'][value='idle']:not(:checked))) :global(.bench-pane[data-metric='idle']),
  .bench:has(:global(input[name='bench-metric'][value='import']:not(:checked))) :global(.bench-pane[data-metric='import']) {
    visibility: hidden;
  }

  /* Idle CPU has no Windows reading. Picked on Linux and carried over, it falls
     back to the whole table. */
  .bench:has(:global(input[name='bench-system'][value='windows']:checked)):has(:global(input[name='bench-metric'][value='idle']:checked)):has(:global(input[name='bench-size'][value='10000']:checked)) :global(.bench-pane[data-system='windows'][data-size='10000'][data-metric='all']:not([data-storage])),
  .bench:has(:global(input[name='bench-system'][value='windows']:checked)):has(:global(input[name='bench-metric'][value='idle']:checked)):has(:global(input[name='bench-size'][value='10000']:checked)):has(:global(input[name='bench-storage'][value='ssd']:checked)) :global(.bench-pane[data-system='windows'][data-size='10000'][data-storage='ssd'][data-metric='all']),
  .bench:has(:global(input[name='bench-system'][value='windows']:checked)):has(:global(input[name='bench-metric'][value='idle']:checked)):has(:global(input[name='bench-size'][value='10000']:checked)):has(:global(input[name='bench-storage'][value='hdd']:checked)) :global(.bench-pane[data-system='windows'][data-size='10000'][data-storage='hdd'][data-metric='all']),
  .bench:has(:global(input[name='bench-system'][value='windows']:checked)):has(:global(input[name='bench-metric'][value='idle']:checked)):has(:global(input[name='bench-size'][value='60000']:checked)) :global(.bench-pane[data-system='windows'][data-size='60000'][data-metric='all']:not([data-storage])),
  .bench:has(:global(input[name='bench-system'][value='windows']:checked)):has(:global(input[name='bench-metric'][value='idle']:checked)):has(:global(input[name='bench-size'][value='60000']:checked)):has(:global(input[name='bench-storage'][value='ssd']:checked)) :global(.bench-pane[data-system='windows'][data-size='60000'][data-storage='ssd'][data-metric='all']),
  .bench:has(:global(input[name='bench-system'][value='windows']:checked)):has(:global(input[name='bench-metric'][value='idle']:checked)):has(:global(input[name='bench-size'][value='60000']:checked)):has(:global(input[name='bench-storage'][value='hdd']:checked)) :global(.bench-pane[data-system='windows'][data-size='60000'][data-storage='hdd'][data-metric='all']) {
    visibility: visible;
  }

  /* A switch with nothing to pick on one system. It keeps its place, so the
     row doesn't move when the system changes. */
  .bench:has(:global(input[name='bench-system'][value='linux']:checked)) :global([data-without~='linux']),
  .bench:has(:global(input[name='bench-system'][value='windows']:checked)) :global([data-without~='windows']) {
    visibility: hidden;
  }

  /* A whole section that only one system has. */
  .bench:has(:global(input[name='bench-system'][value='linux']:not(:checked))) :global([data-only='linux']) {
    display: none;
  }
</style>
