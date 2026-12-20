<script lang="ts">
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'
  import { Hash } from '@lucide/svelte'
  import SiDiscord from './icons/SiDiscord.svelte'
  import SiGithub from './icons/SiGithub.svelte'
  import LanguagePicker from './LanguagePicker.svelte'
  import Logo from './Logo.svelte'

  interface Props {
    stars: number
  }

  const { stars }: Props = $props()

  const { t, href } = i18n()

  const starLabel = $derived(
    stars >= 1000 ? `${(stars / 1000).toFixed(1).replace(/\.0$/, '')}k` : String(stars),
  )
</script>

<header class="mast">
  <a class="brand plain" href={href('/')} aria-label={t('nav-home')}>
    <Logo size="1em" />
    <span>rox</span>
  </a>

  <nav aria-label={t('nav-main')}>
    <a href={SITE.addons} rel="noreferrer">{t('nav-addons')}</a>
  </nav>

  <div class="chat">
    <a class="plain" href={SITE.discord} rel="noreferrer" aria-label={t('footer-discord')} title={t('footer-discord')}>
      <SiDiscord size={19} title="" aria-hidden="true" />
    </a>
    <a class="plain" href={SITE.chat} rel="noreferrer" aria-label={t('footer-irc')} title={t('footer-irc')}>
      <Hash size={19} strokeWidth={2.2} aria-hidden="true" />
    </a>
  </div>

  <a class="source plain" href={SITE.repo} rel="noreferrer" aria-label={t('nav-github.stars', { stars })}>
    <SiGithub size={19} title="" aria-hidden="true" />
    <span class="word">GitHub</span>
    <span class="stars" aria-hidden="true">
      <svg viewBox="0 0 24 24"><path d="M12 2.6l2.9 5.9 6.5.9-4.7 4.6 1.1 6.5-5.8-3-5.8 3 1.1-6.5L2.6 9.4l6.5-.9z" /></svg>
      {starLabel}
    </span>
  </a>

  <LanguagePicker />

  <a class="get plain" href={href('/download')}>{t('nav-download')}</a>
</header>

<style>
  .mast,
  .mast a,
  nav {
    display: flex;
    align-items: center;
  }

  /* Above the home page's opening artwork, which runs up underneath it. */
  .mast {
    position: relative;
    z-index: 5;
    min-height: var(--mast);
    margin-inline: var(--edge);
    gap: clamp(16px, 2.2vw, 44px);
    border-bottom: 1px solid var(--border);
    color: var(--text-bright);
    font-size: clamp(15px, 1.08vw, 19px);
    font-weight: 500;
  }

  .mast a {
    gap: 0.35em;
    color: inherit;
    white-space: nowrap;
  }

  .mast a:hover {
    color: var(--accent-text);
  }

  .brand {
    gap: 0.19em !important;
    padding-bottom: 0.12em;
    font: 820 clamp(32px, 2.6vw, 50px) / 1 var(--font-display);
    letter-spacing: -0.085em;
  }

  .brand :global(svg) {
    color: var(--accent);
    transform: translateY(0.07em);
  }

  nav {
    margin-left: auto;
  }

  .chat {
    display: flex;
    gap: clamp(12px, 1.1vw, 20px);
  }

  .source {
    gap: 0.55em !important;
  }

  .stars {
    display: inline-flex;
    align-items: center;
    gap: 0.25em;
    padding-left: 0.6em;
    border-left: 1px solid var(--border);
    color: var(--text);
    font: 480 0.8em var(--font-mono);
    letter-spacing: -0.04em;
  }

  .stars svg {
    width: 0.95em;
    height: 0.95em;
    fill: currentcolor;
  }

  .get {
    padding: 0.46em 1em;
    border: 1px solid currentcolor;
    border-radius: var(--download-radius);
    background: var(--bg-soft);
  }

  @media (max-width: 1250px) {
    .word {
      display: none;
    }
  }

  @media (max-width: 950px) {
    .mast {
      gap: 14px;
      font-size: 14px;
    }
  }

  /* These links are also in the footer, and a phone has no room for them
     beside a translated Download. */
  @media (max-width: 560px) {
    nav,
    .chat {
      display: none;
    }

    .source {
      margin-left: auto;
    }
  }

  @media (max-width: 420px) {
    .stars {
      display: none;
    }
  }
</style>
