<script lang="ts">
  import { base } from '$app/paths'
  import WorkspaceLightbox from '$components/WorkspaceLightbox.svelte'
  import WorkspacePeek from '$components/WorkspacePeek.svelte'
  import { WORKSPACES } from '$data/workspaces'
  import { i18n } from '$lib/i18n/context'
  import { ChevronLeft, ChevronRight, Maximize2, Moon, Shuffle, Sun } from '@lucide/svelte'

  const { t } = i18n()

  const lines: Record<string, string> = {
    default: t('bar-line-default'),
    foobar: t('bar-line-foobar'),
    catrox: t('bar-line-catrox'),
    llama: t('bar-line-llama'),
    metro: t('bar-line-metro'),
    phosphor: t('bar-line-phosphor'),
    critters: t('bar-line-critters'),
    diffuse: t('bar-line-diffuse'),
    evergreen: t('bar-line-evergreen'),
  }

  // enhance.js has no catalog, so the hover card and the large view read
  // their words from here.
  const looks = JSON.stringify(WORKSPACES.map(look => ({
    id: look.id,
    name: look.name,
    line: lines[look.id] ?? '',
    blurb: t(look.key),
    alt: t(`${look.key}.alt`),
  })))
</script>

<!--
  Picks the workspace that colours the page, and light or dark. Fixed to the
  foot of the window on every page. enhance.js wires it, and it stays hidden
  until that script's class is on <html>.
-->
<div class="strip" role="group" aria-label={t('bar-group')} data-looks={looks} data-shots="{base}/screenshots/">
  <span class="caps">{t('bar-workspace')}</span>

  <button class="step prev" type="button" aria-label={t('bar-previous')} data-look-step="-1">
    <ChevronLeft size={20} aria-hidden="true" />
  </button>
  <button class="name" type="button" aria-haspopup="dialog" data-lightbox-open>
    <span aria-live="polite" data-look-name>{WORKSPACES[0].name}</span>
    <span class="visually-hidden">{t('bar-browse')}</span>
    <Maximize2 size={12} strokeWidth={2.4} aria-hidden="true" />
  </button>
  <button class="step next" type="button" aria-label={t('bar-next')} data-look-step="1">
    <ChevronRight size={20} aria-hidden="true" />
  </button>

  <div class="picks" role="group" aria-label={t('nav-workspaces')}>
    {#each WORKSPACES as look, i (look.id)}
      <button
        type="button"
        title={look.name}
        aria-label={look.name}
        aria-pressed={i === 0}
        data-look={look.id}
        data-look-pick={look.name}
      ></button>
    {/each}
  </div>

  <button class="shuffle" type="button" aria-label={t('bar-shuffle')} title={t('bar-shuffle')} data-look-shuffle>
    <Shuffle size={18} aria-hidden="true" />
  </button>

  <button class="mode theme-toggle" type="button" title={t('theme-toggle')}>
    <span class="visually-hidden">{t('theme-toggle.label')}</span>
    <Sun class="sun" size={20} aria-hidden="true" />
    <Moon class="moon" size={19} aria-hidden="true" />
  </button>
</div>

<WorkspacePeek />
<WorkspaceLightbox />

<style>
  .strip,
  .picks,
  button {
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .strip {
    position: fixed;
    z-index: 20;
    bottom: calc(14px + env(safe-area-inset-bottom, 0px));
    left: 50%;
    transform: translateX(-50%);
    width: min(648px, calc(100% - 24px));
    padding: 6px 9px;
    border-radius: 7px;
    background: var(--bg-raised);
    box-shadow:
      0 8px 32px #0004,
      0 1px 3px #0002,
      inset 0 0 0 1px var(--border);
    color: var(--text-bright);
  }

  :global(html:not(.js)) .strip {
    display: none;
  }

  .caps {
    flex: 0 0 106px;
    text-align: center;
    color: var(--text);
  }

  button {
    height: 42px;
    min-width: 36px;
    padding: 0;
    border: none;
    background: transparent;
    color: inherit;
    cursor: pointer;
  }

  button:hover {
    color: var(--accent-text);
  }

  /* Reads as a control: a hairline box with the expand mark, and the
     workspace colour on hover. */
  .name {
    gap: 7px;
    flex: 0 0 118px;
    min-width: 0;
    height: 32px;
    padding: 0 8px;
    border: 1px solid var(--border);
    border-radius: var(--download-radius);
    font: 520 13px var(--font-mono);
    letter-spacing: -0.04em;
  }

  .name [data-look-name] {
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }

  .step,
  .shuffle {
    flex: 0 0 36px;
  }

  .name :global(svg) {
    flex: none;
    color: var(--text-dim);
  }

  .name:hover {
    border-color: var(--accent-text);
  }

  .name:hover :global(svg) {
    color: inherit;
  }

  .picks {
    flex: 1 1 0;
    min-width: 0;
    margin-inline: 12px 4px;
  }

  .picks button {
    flex: 1;
    min-width: 0;
    max-width: 36px;
  }

  /* Each swatch carries its own data-look, so --look here is that
     workspace's colour and not the page's. */
  .picks button::before {
    content: '';
    width: 67%;
    height: 12px;
    background: var(--look);
    transform: skew(-12deg);
    transition: height 0.18s;
  }

  /* Critters is near white and Diffuse turns teal by day. */
  .picks button[data-look='critters']::before {
    background: #bbbbbb;
  }

  :global(html.light) .picks button[data-look='diffuse']::before {
    background: #51aaa5;
  }

  .picks button:hover::before {
    height: 19px;
  }

  .picks button[aria-pressed='true']::before {
    height: 28px;
  }

  .shuffle {
    margin-right: 6px;
  }

  .mode {
    flex: 0 0 50px;
    padding-left: 8px;
    border-left: 1px solid var(--border);
  }

  .mode :global(.moon),
  :global(html.light) .mode :global(.sun) {
    display: none;
  }

  :global(html.light) .mode :global(.moon) {
    display: block;
  }

  @media (max-width: 660px) {
    .caps {
      display: none;
    }

    .mode {
      flex-basis: 42px;
    }
  }

  @media (max-width: 465px) {
    .strip {
      bottom: calc(8px + env(safe-area-inset-bottom, 0px));
      width: calc(100% - 16px);
      padding: 4px 6px;
    }

    .step {
      display: none;
    }

    .name {
      flex-basis: 95px;
      font-size: 11px;
    }

    .mode {
      flex-basis: 36px;
      padding-left: 5px;
    }

    .picks {
      margin-inline: 5px 0;
    }

    .shuffle {
      margin-right: 2px;
    }
  }

  @media (max-width: 365px) {
    .name {
      flex-basis: 34px;
      padding: 0 9px;
    }

    .name span:first-child {
      display: none;
    }
  }
</style>
