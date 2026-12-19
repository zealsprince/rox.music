<script lang="ts">
  import { base } from '$app/paths'
  import { i18n } from '$lib/i18n/context'
  import { SkipForward } from '@lucide/svelte'

  const { t } = i18n()
</script>

<!--
  Fills the Milkdrop tab's frame in Visuals.svelte. The still is a frame from
  the live figure. src/home/milkdrop.ts fetches the engine when the tab is
  about to open and draws over it, in the colours of the page's look.
-->
<div class="milk" data-milkdrop data-engine="{base}/js/milkdrop.js" data-presets="{base}/milkdrop/">
  <div class="milk-view" role="img" aria-label={t('home-milkdrop.alt')} data-milkdrop-view>
    <img class="milk-still" src="{base}/home/milkdrop-still.webp" alt="" width="960" height="540" loading="lazy" decoding="async" />
  </div>

  <span class="milk-name" aria-live="polite" data-milkdrop-name></span>

  <button type="button" class="milk-next" data-milkdrop-next>
    <SkipForward size={15} aria-hidden="true" />
    <span>{t('home-milkdrop-fig.next')}</span>
  </button>
</div>

<style>
  .milk {
    position: relative;
    width: 100%;
    height: 100%;
    overflow: hidden;
    background: #000;
  }

  .milk-view {
    position: absolute;
    inset: 0;
  }

  .milk-still,
  .milk-view :global(canvas) {
    position: absolute;
    inset: 0;
    display: block;
    width: 100%;
    height: 100%;
    max-width: none;
  }

  .milk-still {
    object-fit: cover;
  }

  /* No fade in. The still is the default look's, and fading over it would
     show its gold through any other look for half a second. The first
     frame is already a full picture. */
  .milk-view :global(canvas) {
    opacity: 0;
  }

  .milk-view :global(canvas.lit) {
    opacity: 1;
  }

  /* The name and the button only mean something once a preset runs. */
  .milk-name,
  .milk-next {
    position: absolute;
    z-index: 3;
    display: none;
  }

  .milk:global(.running) .milk-name {
    display: block;
  }

  .milk:global(.running) .milk-next {
    display: flex;
  }

  /* rox names a preset in the corner for a few seconds when it changes. The
     --safe insets come from Visuals.svelte, where the picture runs past the
     part a control can sit on. */
  .milk-name {
    top: calc(var(--safe-t, 0px) + clamp(12px, 1.4vw, 22px));
    left: calc(var(--safe-l, 0px) + clamp(12px, 1.4vw, 22px));
    max-width: calc(100% - var(--safe-l, 0px) - var(--safe-r, 0px) - 2 * clamp(12px, 1.4vw, 22px));
    overflow: hidden;
    padding: 6px 11px;
    border-radius: 999px;
    background: rgb(5 5 5 / 0.62);
    color: #f4f3ef;
    font: 500 clamp(11px, 0.78vw, 13px) / 1.2 var(--font-sans);
    text-overflow: ellipsis;
    white-space: nowrap;
    backdrop-filter: blur(6px);
    opacity: 0;
    transition: opacity 0.6s ease-out;
  }

  .milk-name:global(.shown) {
    opacity: 1;
    transition-duration: 0.2s;
  }

  .milk-next {
    bottom: calc(var(--safe-b, 0px) + clamp(12px, 1.4vw, 22px));
    left: calc(var(--safe-l, 0px) + clamp(12px, 1.4vw, 22px));
    align-items: center;
    gap: 7px;
    padding: 7px 12px 7px 10px;
    border: 0;
    border-radius: 999px;
    background: rgb(5 5 5 / 0.62);
    color: #f4f3ef;
    font: 500 clamp(12px, 0.8vw, 14px) / 1 var(--font-sans);
    cursor: pointer;
    backdrop-filter: blur(6px);
    transition: background-color 0.15s ease-out, color 0.15s ease-out;
  }

  .milk-next:hover {
    background: var(--look);
    color: #111;
  }

  .milk-next:focus-visible {
    outline: 2px solid var(--look);
    outline-offset: 2px;
  }

  @media (prefers-reduced-motion: reduce) {
    .milk-name {
      transition: none;
    }
  }
</style>
