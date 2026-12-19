<script lang="ts">
  import { base } from '$app/paths'
  import { i18n } from '$lib/i18n/context'

  const { t } = i18n()
</script>

<!-- With scripts, the selected capture is loaded when this tab opens. -->
<div class="glass" role="img" aria-label={t('home-shaders.alt')} data-glass data-shots="{base}/screenshots/">
  <noscript>
    <img src="{base}/screenshots/default-dark-1416.webp" alt="" loading="lazy" decoding="async" draggable="false" />
  </noscript>
  <span aria-hidden="true" data-glass-hand></span>
</div>

<style>
  .glass {
    position: absolute;
    inset: 0;
    overflow: hidden;
    user-select: none;
    container-type: size;
  }

  .glass :global(img),
  .glass :global(canvas) {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    max-width: none;
    object-fit: cover;
  }

  /* With WebGL the lens keeps its own silhouette as the crop dissolves.
     Use a broader elliptical fade for the CSS-only magnifier. */
  .glass:global(:not(.lit)) {
    mask-image: radial-gradient(ellipse 50% 50%, #000 42%, #0009 76%, transparent);
  }

  :global([data-look='phosphor']) span,
  :global([data-look='metro']) span {
    border-radius: 24%;
  }

  span {
    position: absolute;
    top: 50%;
    left: 50%;
    width: 78cqmin;
    aspect-ratio: 1;
    translate: -50% -50%;
    border-radius: 50%;
    pointer-events: none;
  }

  .glass:global(.ready) span {
    cursor: grab;
    touch-action: none;
    pointer-events: auto;
  }

  .glass:global(.ready) span:active {
    cursor: grabbing;
  }

  :global(html.js) .glass:global(:not(.ready)) span {
    visibility: hidden;
  }

  .glass:global(:not(.lit)) span {
    backdrop-filter: saturate(1.5) brightness(1.15);
    box-shadow:
      inset 0 0 0 1px var(--look),
      inset 0 0 0 1.5cqmin #fff2,
      inset 0 0 0 2cqmin #0004,
      inset 0 0 7cqmin var(--look),
      0 2cqmin 4cqmin #0005;
  }
</style>
