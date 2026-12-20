<script lang="ts">
  import { HUB } from '$data/pages'
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'
  import { ArrowDownToLine, Bug, Hash, Languages } from '@lucide/svelte'
  import SiDiscord from './icons/SiDiscord.svelte'
  import SiGithub from './icons/SiGithub.svelte'
  import Logo from './Logo.svelte'

  const { t, href, rich } = i18n()

  // The credit is two sentences, and each gets a line of its own so the first
  // never breaks just before its last words. A sentence ends at a full stop
  // and a space, or at a CJK full stop. The link targets hold neither.
  const credit = rich('footer-credit')
  const stop = credit.search(/\.\s|。/)
  const sentences = stop < 0 ? [credit] : [credit.slice(0, stop + 1), credit.slice(stop + 1).trim()]
</script>

<footer>
  <div class="lead">
    <a class="brand plain" href={href('/')} aria-label={t('nav-home')}>
      <Logo size="1em" />
      <span>rox</span>
    </a>

    <!-- The same catalog message <Rich> renders, cut in two. Nothing a visitor
         sends gets near it. -->
    <p class="credit">
      {#each sentences as sentence (sentence)}
        <!-- eslint-disable-next-line svelte/no-at-html-tags -->
        <span>{@html sentence}</span>
      {/each}
    </p>

    <a class="cta plain" href={href('/download')}>
      <ArrowDownToLine size={20} strokeWidth={2.4} aria-hidden="true" />
      {t('download-cta')}
    </a>
  </div>

  <nav aria-label={t('footer-nav')}>
    <a href={href('/download')}>{t('nav-download')}</a>
    <a class="plain" href={SITE.addons} rel="noreferrer">{t('nav-addons')}</a>
    <a href={href(HUB.path)}>{t(HUB.key)}</a>
    <a href={href('/how-rox-is-made')}>{t('page-made')}</a>
    <a class="plain" href={SITE.repo} rel="noreferrer">
      <SiGithub size={15} title="" aria-hidden="true" />
      {t('footer-source')}
    </a>
    <!-- Not a flex row: one would eat the spaces around the slash and brackets. -->
    <span class="chat">
      <Hash size={15} strokeWidth={2} aria-hidden="true" />
      <span>
        {t('footer-irc')} (<a class="plain" href={SITE.chatDirect}>{t('footer-irc-direct')}</a>
        /
        <a class="plain" href={SITE.chat} rel="noreferrer">{t('footer-irc-web')}</a>)
      </span>
    </span>
    <a class="plain" href={SITE.discord} rel="noreferrer">
      <SiDiscord size={15} title="" aria-hidden="true" />
      {t('footer-discord')}
    </a>
    <a class="plain" href={SITE.issues} rel="noreferrer">
      <Bug size={15} strokeWidth={2} aria-hidden="true" />
      {t('footer-bug')}
    </a>
    <a class="plain" href={SITE.translate} rel="noreferrer">
      <Languages size={15} strokeWidth={2} aria-hidden="true" />
      {t('footer-translate')}
    </a>
  </nav>
</footer>

<style>
  footer {
    padding: 40px var(--edge) 28px;
    border-top: 1px solid var(--border);
    background: var(--bg-plate);
    color: var(--text);
    font-size: 15px;
  }

  .lead {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 22px 3vw;
  }

  .brand {
    display: flex;
    align-items: center;
    gap: 0.19em;
    padding-bottom: 0.12em;
    color: var(--text-bright);
    font: 820 clamp(32px, 2.6vw, 50px) / 1 var(--font-display);
    letter-spacing: -0.085em;
  }

  .brand :global(svg) {
    color: var(--accent);
    transform: translateY(0.07em);
  }

  .credit {
    flex: 1 1 320px;
  }

  .credit span {
    display: block;
    text-wrap: balance;
  }

  .credit :global(a) {
    color: inherit;
    text-decoration: underline;
    text-underline-offset: 3px;
  }

  .credit :global(a:hover) {
    color: var(--text-bright);
  }

  .lead .cta {
    margin-left: auto;
    font-size: clamp(16px, 1.1vw, 20px);
  }

  nav {
    display: flex;
    flex-wrap: wrap;
    gap: 10px 28px;
    margin-top: 30px;
    padding-top: 22px;
    border-top: 1px solid var(--border);
  }

  nav a,
  .chat {
    display: inline-flex;
    align-items: center;
    gap: 0.4rem;
    color: var(--text);
  }

  nav a:hover {
    color: var(--text-bright);
  }

  .chat {
    white-space: nowrap;
  }

  .chat a {
    display: inline;
    text-decoration: underline;
    text-underline-offset: 0.2em;
  }

  @media (max-width: 700px) {
    .lead .cta {
      margin-left: 0;
    }
  }
</style>
