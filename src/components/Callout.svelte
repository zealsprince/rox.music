<script lang="ts">
  import type { Snippet } from 'svelte'
  import { Info } from '@lucide/svelte'

  interface Props {
    label?: string
    children: Snippet
  }

  const { label, children }: Props = $props()
</script>

<aside class="callout">
  {#if label}
    <p class="label">
      <Info size={14} strokeWidth={2.4} aria-hidden="true" />
      {label}
    </p>
  {/if}
  <div class="body">
    {@render children()}
  </div>
</aside>

<style>
  .callout {
    background: var(--bg-panel);
    border: var(--hairline) solid var(--border);
    border-radius: var(--radius);
    border-left: 2px solid var(--accent);
    padding: var(--space-md);
  }

  .label {
    display: flex;
    align-items: center;
    gap: 0.4rem;
    margin-bottom: var(--space-sm);
    color: var(--text-muted);
    font-size: var(--step--1);
    font-weight: 500;
    text-transform: uppercase;
    letter-spacing: 0.08em;
  }

  .body {
    color: var(--text-secondary);
    font-size: var(--step--1);
  }

  .body :global(> * + *) {
    margin-top: var(--space-md);
  }
</style>
