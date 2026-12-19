<script lang="ts">
  import { WORKSPACES } from '$data/workspaces'
  import { i18n } from '$lib/i18n/context'
  import { ChevronLeft, ChevronRight, X } from '@lucide/svelte'

  const { t } = i18n()
</script>

<!--
  The large view of the nine workspaces, opened from the name in the bar.
  enhance/workspaces.ts fills it from the bar's data-looks. Stepping through
  only recolours the dialog. The apply button is what changes the site.
-->
<dialog class="lightbox" aria-labelledby="lightbox-name" closedby="any" data-lightbox>
  <div class="sheet">
    <div class="caps rule">
      <span>{t('bar-workspace')}</span>
      <span data-lightbox-index></span>
      <form method="dialog">
        <button class="close" type="submit" aria-label={t('bar-close')}>
          <X size={20} aria-hidden="true" />
        </button>
      </form>
    </div>

    <div class="shots" data-lightbox-shots></div>

    <div class="foot">
      <button class="step" type="button" aria-label={t('bar-previous')} data-lightbox-step="-1">
        <ChevronLeft size={26} aria-hidden="true" />
      </button>

      <!-- enhance/workspaces.ts stacks an invisible copy of every workspace's
           text in here, so the bar is as tall as the longest one at any width
           and the arrows never move. -->
      <div class="words" data-lightbox-words>
        <div class="said">
          <h2 id="lightbox-name" data-lightbox-name>{WORKSPACES[0].name}</h2>
          <p data-lightbox-blurb></p>
        </div>
      </div>

      <button class="step" type="button" aria-label={t('bar-next')} data-lightbox-step="1">
        <ChevronRight size={26} aria-hidden="true" />
      </button>

      <!-- Both labels are always laid out, so the button keeps one width and
           the arrow beside it stays put. -->
      <button class="apply" type="button" data-lightbox-apply>
        <span class="to-apply">{t('bar-apply')}</span>
        <span class="applied">{t('bar-applied')}</span>
      </button>
    </div>
  </div>
</dialog>

<style>
  .lightbox {
    /* Wide enough for the largest capture, narrow enough that it and the
       text under it fit the window's height. */
    width: min(1416px, calc(100vw - 24px), max(440px, (100dvh - 260px) * 1.616));
    max-width: none;
    max-height: calc(100dvh - 24px);
    padding: 0;
    border: 1px solid var(--border-light);
    background: var(--bg-raised);
    color: var(--text-bright);
    overflow: auto;
    overscroll-behavior: contain;
  }

  .lightbox::backdrop {
    background: #000c;
  }

  :global(html:has(dialog.lightbox[open])) {
    overflow: hidden;
  }

  .rule {
    display: grid;
    grid-template-columns: 1fr auto auto;
    align-items: center;
    gap: 16px;
    padding-left: 14px;
    border-bottom: 1px solid var(--border);
    border-left: 8px solid var(--look);
    color: var(--text-dim);
  }

  .rule span:nth-child(2) {
    color: var(--text-bright);
  }

  button {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 0;
    border: none;
    background: transparent;
    color: inherit;
    cursor: pointer;
  }

  .close {
    width: 46px;
    height: 42px;
    border-left: 1px solid var(--border);
  }

  .close:hover,
  .step:hover {
    color: var(--look);
  }

  :global(html.light) .close:hover,
  :global(html.light) .step:hover {
    color: var(--look-ink);
  }

  .shots {
    position: relative;
    aspect-ratio: 1416 / 876;
    background: var(--bg-root);
  }

  .shots :global(picture),
  .shots :global(img) {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
  }

  .shots :global(img) {
    object-fit: contain;
  }

  .shots :global(picture) {
    opacity: 0;
    transition: opacity 0.15s;
  }

  .shots :global(picture.on) {
    opacity: 1;
  }

  .foot {
    display: grid;
    grid-template-columns: auto 1fr auto auto;
    align-items: center;
    border-top: 1px solid var(--border);
  }

  .step {
    align-self: stretch;
    width: 56px;
    min-height: 56px;
  }

  .step:first-child {
    border-right: 1px solid var(--border);
  }

  .step:nth-child(3) {
    border-left: 1px solid var(--border);
  }

  .words {
    display: grid;
    min-width: 0;
    padding: 14px 18px 16px;
  }

  .words > :global(*) {
    display: grid;
    grid-area: 1 / 1;
    align-content: center;
    gap: 6px;
    min-width: 0;
  }

  .words > :global([data-ghost]) {
    visibility: hidden;
  }

  h2 {
    margin: 0;
    font: 650 var(--step-3) / 0.95 var(--font-display);
    letter-spacing: -0.035em;
  }

  p {
    margin: 0;
    max-width: 72ch;
    color: var(--text);
    font: var(--step--1) / 1.45 var(--font-sans);
  }

  .apply {
    display: grid;
    align-self: stretch;
    padding: 0 22px;
    border-left: 1px solid transparent;
    background: var(--look);
    color: #181818;
    white-space: nowrap;
  }

  .apply span {
    grid-area: 1 / 1;
  }

  .to-apply {
    font: 600 14px var(--font-sans);
  }

  .applied {
    visibility: hidden;
    font: 520 12px var(--font-mono);
    text-transform: uppercase;
    letter-spacing: 0.065em;
  }

  .apply:disabled .to-apply {
    visibility: hidden;
  }

  .apply:disabled .applied {
    visibility: visible;
  }

  .apply:hover {
    background: color-mix(in srgb, var(--look) 80%, white);
  }

  .apply:disabled {
    cursor: default;
    background: transparent;
    color: var(--text-dim);
    border-color: var(--border);
  }

  /* The same two overrides the bar's chips make: Critters is near white and
     Diffuse turns teal by day. */
  .lightbox:global([data-look='critters']) {
    --look: #bbbbbb;
  }

  :global(html.light) .lightbox:global([data-look='diffuse']) {
    --look: #51aaa5;
  }

  @media (max-width: 720px) {
    .foot {
      grid-template-columns: auto 1fr auto;
    }

    .words {
      grid-row: 1;
      grid-column: 1 / -1;
      border-bottom: 1px solid var(--border);
    }

    .step:first-child {
      grid-area: 2 / 1;
    }

    .step:nth-child(3) {
      grid-area: 2 / 3;
    }

    .apply {
      grid-area: 2 / 2;
      min-height: 56px;
      border-right: 1px solid transparent;
    }
  }
</style>
