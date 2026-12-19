<script lang="ts">
  import { base } from '$app/paths'
  import AppearanceBar from '$components/AppearanceBar.svelte'
  import Footer from '$components/Footer.svelte'
  import Header from '$components/Header.svelte'
  import { setI18n } from '$lib/i18n/context'
  import '../app.scss'
  import '../looks.scss'
  import '../looks-icons/icons.scss'

  const { children, data } = $props()

  // svelte-ignore state_referenced_locally
  const { t } = setI18n(data.locale, data.path)
</script>

<svelte:head>
  <script defer src="{base}/js/enhance.js"></script>
</svelte:head>

<a class="skip" href="#main">{t('skip-to-content')}</a>

<Header stars={data.repo.stars} />

<main id="main">
  {@render children()}
</main>

<Footer />

<AppearanceBar />

<style>
  main {
    flex: 1 0 auto;
  }

  .skip {
    position: absolute;
    left: -9999px;
    top: 0;
    z-index: 100;
    background: var(--accent);
    color: var(--text-on-accent);
    padding: var(--space-xs) var(--space-md);
  }

  .skip:focus {
    left: 0;
  }
</style>
