<!--
  The workspaces page is gone. GitHub Pages can't answer with a redirect, so
  each locale's old address is a page that sends the visitor on to the looks
  on the home page. A redirect() in a load function did the same, but the
  prerenderer then saved a second file named after the target's hash.
-->
<script lang="ts">
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'

  const { t, href } = i18n()
  const target = `${href('/')}#looks`
</script>

<svelte:head>
  <title>{SITE.name}</title>
  <meta http-equiv="refresh" content="0;url={target}" />
  <meta name="robots" content="noindex, follow" />
</svelte:head>

<section class="shell intro">
  <p><a href={target}>{t('home-exchange-workspace.link')}</a></p>
</section>
