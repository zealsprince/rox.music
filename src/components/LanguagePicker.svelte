<script lang="ts">
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'
  import { LOCALES } from '$lib/i18n/registry'
  import { Check, Languages } from '@lucide/svelte'

  const { t, alternate, path, info } = i18n()
</script>

<details class="lang">
  <summary title={t('language-picker')}>
    <Languages size={16} strokeWidth={2} aria-hidden="true" />
    <span class="visually-hidden">{t('language-picker')}</span>
    <span class="current" aria-hidden="true">{info.native}</span>
  </summary>

  <ul>
    {#each LOCALES as locale (locale.id)}
      <li>
        <a
          class="plain"
          href={alternate(locale.id, path)}
          hreflang={locale.htmlLang}
          lang={locale.htmlLang}
          aria-current={locale.id === info.id ? 'true' : undefined}
        >
          <span class="flag" aria-hidden="true">{locale.flag}</span>
          {locale.native}
          {#if locale.id === info.id}
            <Check class="tick" size={14} strokeWidth={2.4} aria-hidden="true" />
          {/if}
        </a>
      </li>
    {/each}

    <li class="missing">
      <a class="plain" href={SITE.translate} rel="noreferrer">
        {t('language-missing')}
      </a>
    </li>
  </ul>
</details>

<style>
  .lang {
    position: relative;
  }

  summary {
    display: inline-flex;
    align-items: center;
    gap: 0.35rem;
    padding: 0.2rem 0.35rem;
    border: var(--hairline) solid transparent;
    border-radius: var(--download-radius);
    color: var(--text-secondary);
    cursor: pointer;
    list-style: none;
  }

  /* Safari draws its own triangle through a pseudo-element the standard rule
     above doesn't reach. */
  summary::-webkit-details-marker {
    display: none;
  }

  summary:hover,
  .lang[open] summary {
    color: var(--text-bright);
    border-color: var(--border);
    background: var(--bg-control);
  }

  ul {
    position: absolute;
    right: 0;
    top: calc(100% + 0.4rem);
    z-index: 20;
    min-width: 10rem;
    margin: 0;
    padding: 0.25rem;
    list-style: none;
    background: var(--bg-panel);
    border: var(--hairline) solid var(--border);
    border-radius: min(var(--radius), 18px);
    box-shadow: 0 8px 24px rgb(0 0 0 / 25%);
  }

  ul a {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    padding: 0.35rem 0.5rem;
    border-radius: clamp(0px, var(--radius) - 4px, 14px);
    color: var(--text-secondary);
    white-space: nowrap;
  }

  ul a:hover {
    background: var(--bg-control);
    color: var(--text-bright);
  }

  ul a[aria-current] {
    color: var(--text-bright);
  }

  .flag {
    /* The emoji sits on a different metric to the text beside it and drifts a
       hair high in most system fonts. */
    font-size: 1rem;
    line-height: 1;
  }

  ul a :global(.tick) {
    margin-left: auto;
    color: var(--accent-text);
  }

  .missing {
    margin-top: 0.25rem;
    padding-top: 0.25rem;
    border-top: var(--hairline) solid var(--border);
  }

  .missing a {
    color: var(--text-muted);
    font-size: var(--step--1);
  }

  @media (max-width: 48rem) {
    .current {
      display: none;
    }

    /* The button sits left of centre here, so the menu hangs off the header's
       right edge instead of the button's. */
    .lang {
      position: static;
    }

    ul {
      top: 100%;
    }
  }
</style>
