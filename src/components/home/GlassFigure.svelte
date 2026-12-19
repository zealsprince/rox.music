<script lang="ts">
  import { base } from '$app/paths'
  import { i18n } from '$lib/i18n/context'

  const { t } = i18n()
</script>

<!--
  Fills the Shaders tab's frame in Visuals.svelte. The still is a frame
  captured from the live figure, so the plate reads the same without the
  script or without WebGL 2. src/home/glass.ts draws over it.
-->
<div class="glass" role="img" aria-label={t('home-shaders.alt')} data-glass data-cover="{base}/home/covers/3.jpg">
  <img class="glass-still" src="{base}/home/glass-still.webp" alt="" width="1600" height="900" loading="lazy" decoding="async" />
  <div class="glass-hand" aria-hidden="true" data-glass-hand>
    <span lang="en">screen</span>
  </div>
</div>

<style>
  .glass {
    position: relative;
    width: 100%;
    height: 100%;
    overflow: hidden;
    background: #111214;
  }

  .glass-still,
  .glass :global(canvas) {
    position: absolute;
    inset: 0;
    display: block;
    width: 100%;
    height: 100%;
    max-width: none;
  }

  .glass-still {
    object-fit: cover;
  }

  .glass :global(canvas) {
    opacity: 0;
    transition: opacity 0.4s ease-out;
  }

  .glass :global(canvas.lit) {
    opacity: 1;
  }

  /*
    Sits over the pane while the shader runs. It carries the label and takes
    the touch drag, so a finger anywhere else on the frame still scrolls.
  */
  .glass-hand {
    position: absolute;
    top: 0;
    left: 0;
    display: none;
    cursor: grab;
    touch-action: none;
    user-select: none;
  }

  .glass-hand:active {
    cursor: grabbing;
  }

  .glass:global(.running) .glass-hand {
    display: block;
  }

  .glass-hand span {
    position: absolute;
    bottom: 100%;
    left: 0;
    padding-bottom: 5px;
    border-bottom: 1px solid currentColor;
    color: var(--look);
    font: 500 clamp(9px, 0.62vw, 12px) / 1 var(--font-mono);
    letter-spacing: 0.08em;
    white-space: nowrap;
  }
</style>
