<script lang="ts">
  import Callout from '$components/Callout.svelte'
  import Meta from '$components/Meta.svelte'
  import Rich from '$components/Rich.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { SIDE_PAGES } from '$data/pages'
  import { YEAR } from '$data/site'
  import { i18n } from '$lib/i18n/context'

  const { t, href } = i18n()

  const TITLE = t('more-title')
  const DESCRIPTION = t('more-title.description')
</script>

<Meta title={t('nav-more')} fullTitle={TITLE} description={DESCRIPTION} />
<StructuredData name={TITLE} description={DESCRIPTION} breadcrumb={t('nav-more')} />

<section class="shell narrow intro">
  <h1>{TITLE}</h1>
  <p class="prose lede">{t('more-lede')}</p>
</section>

<section class="shell narrow block">
  <Callout label={t('more-why')}>
    <p><Rich key="more-why.p1" args={{ year: YEAR }} /></p>
    <p><Rich key="more-why.p2" /></p>
    <p><Rich key="more-why.p3" /></p>
  </Callout>
</section>

<section class="shell narrow block">
  <h2>{t('more-pages')}</h2>
  <ul class="pages wide">
    {#each SIDE_PAGES as item (item.path)}
      <li>
        <h3><a href={href(item.path)}>{t(item.key)}</a></h3>
        <p>{t(`${item.key}.blurb`)}</p>
      </li>
    {/each}
  </ul>
</section>

<section class="shell narrow block closer">
  <p class="prose"><Rich key="more-closer" /></p>
</section>

<style>
  /* One row per page, ruled off like the guides on the home page, in two
     columns on a wide window. */
  .pages {
    display: grid;
    margin: 0;
    padding: 0;
    border-bottom: 1px solid var(--border);
    list-style: none;
  }

  @media (min-width: 951px) {
    .pages {
      grid-template-columns: repeat(2, minmax(0, 1fr));
      column-gap: var(--gap);
    }
  }

  .pages li {
    padding-block: 1.1em 1.25em;
    border-top: 1px solid var(--border);
  }

  .pages h3 {
    margin-bottom: 0.3em;
    font-size: clamp(19px, 1.65vw, 32px);
    line-height: 1.2;
  }

  .pages h3 a {
    color: var(--text-bright);
  }

  .pages h3 a:hover {
    color: var(--accent-text);
  }

  .pages p {
    max-width: 62ch;
    color: var(--text);
  }
</style>
