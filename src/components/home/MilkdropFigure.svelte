<script lang="ts">
  import { base } from '$app/paths'
  import { i18n } from '$lib/i18n/context'
  import { Shuffle } from '@lucide/svelte'

  const { t } = i18n()
</script>

<!--
  Fills the Milkdrop tab's frame in Visuals.svelte. src/home/milkdrop.ts
  fetches the engine when the tab is about to open and draws in the colours
  of the page's look. The still is for where the engine never runs.
-->
<div class="milk" data-milkdrop data-engine="{base}/js/milkdrop.js" data-presets="{base}/milkdrop/">
  <div class="milk-view" role="img" aria-label={t('home-milkdrop.alt')} data-milkdrop-view>
    <img class="milk-still" src="{base}/home/milkdrop-still.webp" alt="" width="960" height="540" loading="lazy" decoding="async" />
  </div>

  <span class="milk-name" aria-live="polite" data-milkdrop-name></span>

  <div class="milk-bar">
    <div class="milk-buttons">
      <button type="button" data-milkdrop-random>
        <Shuffle size={15} aria-hidden="true" />
        <span>{t('home-milkdrop-fig.random')}</span>
      </button>
    </div>

    <div class="milk-dots" role="group" aria-label={t('home-milkdrop-fig.presets')} data-milkdrop-dots></div>
  </div>
</div>

<style>
  .milk {
    position: relative;
    width: 100%;
    height: 100%;
    overflow: hidden;
    background: transparent;
  }

  /* The picture is the safe rect from Visuals.svelte, cornered like the
     workspace's other pictures. */
  .milk-view {
    position: absolute;
    inset: var(--safe-t, 0px) var(--safe-r, 0px) var(--safe-b, 0px) var(--safe-l, 0px);
    overflow: clip;
    border-radius: var(--radius);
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

  /* The still is one preset in one look's colours, so it would flash the
     wrong picture before the engine's first frame. Keep it for visits the
     engine skips: no script, reduced motion, or a failed start. */
  @media (prefers-reduced-motion: no-preference) {
    :global(html.js) .milk:not(:global(.fallback)) .milk-still {
      display: none;
    }

    /* While the engine loads, the empty frame breathes instead. */
    :global(html.js) .milk:not(:global(.running)):not(:global(.fallback)) .milk-view {
      animation: milk-wait 1.8s ease-in-out infinite alternate;
    }
  }

  @keyframes milk-wait {
    from {
      background: color-mix(in srgb, var(--stage-paper) 30%, transparent);
    }

    to {
      background: color-mix(in srgb, var(--stage-paper) 70%, transparent);
    }
  }

  /* Live presets already render in ink on light paper. */
  :global(html.light) .milk-still {
    filter: invert(1) hue-rotate(180deg);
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

  :global([data-look='llama']) .milk-view :global(canvas) {
    image-rendering: pixelated;
  }

  /* The name and the controls only mean something once a preset runs. */
  .milk-name,
  .milk-bar {
    position: absolute;
    z-index: 3;
    display: none;
  }

  .milk:global(.running) .milk-name {
    display: block;
  }

  .milk:global(.running) .milk-bar {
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
    border-radius: var(--download-radius);
    background: color-mix(in srgb, var(--stage-paper) 82%, transparent);
    color: var(--text-bright);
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

  /* The button on the left, dots on the right. Where both don't fit on one
     line the dots take the line above. */
  .milk-bar {
    right: calc(var(--safe-r, 0px) + clamp(12px, 1.4vw, 22px));
    bottom: calc(var(--safe-b, 0px) + clamp(12px, 1.4vw, 22px));
    left: calc(var(--safe-l, 0px) + clamp(12px, 1.4vw, 22px));
    flex-wrap: wrap-reverse;
    align-items: center;
    justify-content: space-between;
    gap: 8px 14px;
  }

  .milk-buttons {
    display: flex;
    gap: 8px;
  }

  .milk-buttons button {
    display: flex;
    align-items: center;
    gap: 7px;
    padding: 7px 12px 7px 10px;
    border: 0;
    border-radius: var(--download-radius);
    background: color-mix(in srgb, var(--stage-paper) 82%, transparent);
    color: var(--text-bright);
    font: 500 clamp(12px, 0.8vw, 14px) / 1 var(--font-sans);
    cursor: pointer;
    backdrop-filter: blur(6px);
    transition: background-color 0.15s ease-out, color 0.15s ease-out;
  }

  .milk-buttons button:hover {
    background: var(--accent);
    color: var(--text-on-accent);
  }

  .milk-buttons button:focus-visible,
  .milk-dots :global(button:focus-visible) {
    outline: 2px solid var(--look);
    outline-offset: 2px;
  }

  /* src/milkdrop.ts fills this with a button per preset. */
  .milk-dots {
    display: flex;
    flex-wrap: wrap;
    padding: 3px 6px;
    border-radius: var(--download-radius);
    background: color-mix(in srgb, var(--stage-paper) 82%, transparent);
    backdrop-filter: blur(6px);
  }

  .milk-dots :global(button) {
    --progress: 0;

    display: grid;
    width: 18px;
    height: 18px;
    padding: 0;
    border: 0;
    border-radius: 50%;
    background: none;
    cursor: pointer;
    place-items: center;
  }

  .milk-dots :global(button)::before {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    background: var(--text-bright);
    content: '';
    opacity: 0.4;
    transition: opacity 0.15s ease-out, transform 0.15s ease-out;
  }

  .milk-dots :global(button:hover)::before {
    opacity: 1;
  }

  .milk-dots :global(button[aria-current])::before {
    background: var(--accent);
    opacity: 1;
    transform: scale(1.5);
  }

  /* Both marks share the button's one cell, the ring around the dot. */
  .milk-dots :global(button)::before,
  .milk-dots :global(button)::after {
    grid-area: 1 / 1;
  }

  /* While the rotation runs, a ring fills around the current dot until the
     next preset takes over. src/milkdrop.ts sets --progress. */
  .milk-dots:global(.auto) :global(button[aria-current])::after {
    width: 16px;
    height: 16px;
    border-radius: 50%;
    background: conic-gradient(var(--accent) calc(var(--progress) * 1turn), color-mix(in srgb, var(--text-bright) 18%, transparent) 0);
    content: '';
    mask: radial-gradient(closest-side, transparent calc(100% - 1.5px), black calc(100% - 1px));
  }

  @media (prefers-reduced-motion: reduce) {
    .milk-name,
    .milk-dots :global(button)::before {
      transition: none;
    }
  }
</style>
