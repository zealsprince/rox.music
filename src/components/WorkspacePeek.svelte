<script lang="ts">
  import { i18n } from '$lib/i18n/context'

  const { t } = i18n()
</script>

<!--
  The card over the bar while a colour chip is hovered or keyboard-focused.
  enhance/workspaces.ts fills it from the bar's data-looks and places it over
  the chip. The chip carries the name for a screen reader, so this is visual.
-->
<div class="peek" aria-hidden="true" data-peek>
  <div class="caps rule">
    <span data-peek-index></span>
    <span class="tag" data-peek-tag hidden>{t('bar-applied')}</span>
  </div>
  <div class="shots" data-peek-shots></div>
  <div class="words">
    <strong data-peek-name></strong>
    <span data-peek-line></span>
  </div>
</div>

<style>
  .peek {
    position: fixed;
    z-index: 21;
    left: 0;
    bottom: 0;
    width: min(332px, calc(100vw - 16px));
    border: 1px solid var(--border-light);
    background: var(--bg-raised);
    color: var(--text-bright);
    box-shadow: 0 12px 40px #0005;
    pointer-events: none;
    visibility: hidden;
    opacity: 0;
    transform: translateY(6px);
    transition:
      opacity 0.12s,
      transform 0.12s,
      visibility 0s 0.12s;
  }

  .peek:global(.open) {
    visibility: visible;
    opacity: 1;
    transform: none;
    transition:
      opacity 0.12s,
      transform 0.12s,
      left 0.14s ease-out;
  }

  /* A tick on the bottom edge points down at the chip. --tip is set beside
     left, so it lands on the chip's centre after clamping. */
  .peek::after {
    content: '';
    position: absolute;
    top: 100%;
    left: var(--tip, 50%);
    width: 1px;
    height: 10px;
    background: var(--look);
    transition: left 0.14s ease-out;
  }

  .rule {
    display: flex;
    justify-content: space-between;
    padding: 6px 10px;
    border-bottom: 1px solid var(--border);
    border-left: 6px solid var(--look);
    color: var(--text-dim);
    font-size: 10px;
  }

  .tag {
    color: var(--text-bright);
  }

  .shots {
    position: relative;
    aspect-ratio: 1416 / 876;
    background: var(--bg-root);
  }

  .shots :global(img) {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    opacity: 0;
    transition: opacity 0.12s;
  }

  .shots :global(img.on) {
    opacity: 1;
  }

  .words {
    display: grid;
    gap: 3px;
    padding: 9px 10px 11px;
    border-top: 1px solid var(--border);
  }

  strong {
    font: 600 18px / 1.1 var(--font-display);
    letter-spacing: -0.02em;
  }

  span {
    font: 13px / 1.35 var(--font-sans);
    color: var(--text);
  }

  .rule span {
    font: inherit;
  }

  .rule span:first-child {
    color: inherit;
  }

  /* The same two overrides the bar's chips make. */
  .peek:global([data-look='critters']) {
    --look: #bbbbbb;
  }

  :global(html.light) .peek:global([data-look='diffuse']) {
    --look: #51aaa5;
  }

  /* A landscape phone has no room for the picture over the bar. */
  @media (max-height: 520px) {
    .shots {
      display: none;
    }
  }
</style>
