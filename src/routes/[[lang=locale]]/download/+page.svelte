<script lang="ts">
  import type { Platform, Release } from '$types/release'
  import type { PageData } from './$types'
  import Callout from '$components/Callout.svelte'
  import DownloadStats from '$components/DownloadStats.svelte'
  import Meta from '$components/Meta.svelte'
  import PlatformIcon from '$components/PlatformIcon.svelte'
  import Rich from '$components/Rich.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { PACKAGES } from '$data/packages'
  import { PLATFORMS } from '$data/platforms'
  import { BRIDGE_NOTES, BRIDGE_VERSION } from '$data/upgrade'
  import { i18n } from '$lib/i18n/context'
  import { parseVersion } from '$lib/version'
  import { Download } from '@lucide/svelte'

  const { data }: { data: PageData } = $props()

  const { t, info } = i18n()

  const TITLE = t('download-title')
  const DESCRIPTION = t('download-title.description')

  const assetFor = (release: Release, id: string) => release.assets.find(a => a.platform === id)

  // Alts are matched to their entry by suffix, not position: a release that
  // predates one carries fewer assets than the platform declares.
  const formatsFor = (platform: Platform, release: Release) => {
    const archive = assetFor(release, platform.id)
    if (!archive)
      return []

    const main = { ...archive, id: 'archive', key: platform.cta, steps: platform.steps, lead: false }
    const alts = platform.alts.flatMap((alt) => {
      const asset = release.alts.find(a =>
        a.platform === platform.id && a.name.endsWith(alt.suffix))
      return asset
        ? [{ ...asset, id: alt.id, key: alt.key, steps: alt.steps, lead: alt.lead === true }]
        : []
    })

    return [...alts.filter(a => a.lead), main, ...alts.filter(a => !a.lead)]
  }

  const mb = (bytes: number): string =>
    `${new Intl.NumberFormat(info.htmlLang, { maximumFractionDigits: 1 })
      .format(bytes / 1024 / 1024)} MB`

  const longDate = (iso: string): string =>
    new Intl.DateTimeFormat(info.htmlLang, {
      dateStyle: 'long',
      timeZone: 'UTC',
    }).format(new Date(iso))

  // A release on a later major than the bridge converts the data folder it opens,
  // and v1 can't read the converted copy.
  const majorOf = (version: string): number => parseVersion(version)?.core[0] ?? 0
  const crosses = (release: Release): boolean =>
    majorOf(release.version) > majorOf(BRIDGE_VERSION)

  // The candidate only exists while it outranks the stable build, so this is
  // usually a list of one.
  const channels = $derived([
    { id: 'stable', release: data.release, label: 'download-channel-stable' },
    ...(data.candidate
      ? [{ id: 'candidate', release: data.candidate, label: 'download-channel-candidate' }]
      : []),
  ])
</script>

<Meta
  title={t('nav-download')}
  fullTitle={TITLE}
  description={DESCRIPTION}
  image="/social/download.png"
  imageAlt={t('download-title.image-alt')}
/>
<StructuredData
  release={data.release}
  name={TITLE}
  description={DESCRIPTION}
  image="/social/download.png"
  breadcrumb={t('nav-download')}
/>

<section class="shell intro">
  <h1>{t('download-h1')}</h1>
  <p class="prose lede">{t('download-h1.lede')}</p>
  <div class="version">
    {#if data.candidate}
      <div class="tabs channel">
        {#each channels as channel (channel.id)}
          <input
            type="radio"
            name="channel"
            id="channel-{channel.id}"
            checked={channel.id === 'stable'}
          />
          <label for="channel-{channel.id}">{t(channel.label)}</label>
        {/each}
      </div>
    {/if}
    {#each channels as channel (channel.id)}
      <p data-channel={channel.id}>
        <strong>v{channel.release.version}</strong>
        <span>{t('download-released', { date: longDate(channel.release.publishedAt) })}</span>
        <a href={channel.release.url} rel="noreferrer">{t('download-notes')}</a>
      </p>
    {/each}
  </div>
  {#each channels as channel (channel.id)}
    {#if crosses(channel.release)}
      <div class="upgrade" data-channel={channel.id}>
        <Callout label={t('download-upgrade')}>
          <p>
            <Rich
              key="download-upgrade.body"
              args={{ version: BRIDGE_VERSION, notes: BRIDGE_NOTES }}
            />
          </p>
        </Callout>
      </div>
    {/if}
  {/each}

  <div class="panels" class:single={!data.candidate}>
    {#each channels as channel (channel.id)}
      <div class="panel" data-channel={channel.id}>
        <div class="cards">
          {#each PLATFORMS as platform (platform.id)}
            {@const formats = formatsFor(platform, channel.release)}
            {@const group = `fmt-${channel.id}-${platform.id}`}
            <article data-platform-card={platform.id}>
              <h2>
                <PlatformIcon platform={platform.id} size={22} />
                {platform.label}
              </h2>

              <!--
                The wrapper stays on a card with nothing to pick between: the subgrid spans
                a fixed six rows, and a card short one child would slide the rest out of
                line.
              -->
              <div class="tabs formats">
                {#if formats.length > 1}
                  {#each formats as format, index (format.id)}
                    <input type="radio" name={group} id="{group}-{format.id}" checked={index === 0} />
                    <label for="{group}-{format.id}">{t(`${format.key}.short`)}</label>
                  {/each}
                {/if}
              </div>

              {#if formats.length > 0}
                <div class="gets">
                  {#each formats as format (format.id)}
                    <a class="get plain" href={format.url}>
                      <Download size={17} strokeWidth={2} aria-hidden="true" />
                      {t(format.key)}
                      <span class="size">{mb(format.size)}</span>
                    </a>
                  {/each}
                </div>
                <p class="filename">
                  {#each formats as format (format.id)}
                    <code>{format.name}</code>
                  {/each}
                </p>
                <div class="howto">
                  {#each formats as format (format.id)}
                    {#if format.steps.length > 1}
                      <ol>
                        {#each format.steps as step (step)}
                          <li><Rich key={step} /></li>
                        {/each}
                      </ol>
                    {:else}
                      <p><Rich key={format.steps[0]} /></p>
                    {/if}
                  {/each}
                </div>
              {:else}
                <p class="missing">
                  <Rich key="download-missing" args={{ platform: platform.label }} />
                </p>
              {/if}

              {#if platform.footnote}
                <p class="footnote"><Rich key={platform.footnote} /></p>
              {/if}
            </article>
          {/each}
        </div>
        {#if channel.id === 'candidate'}
          <p class="note">{t('download-channel-candidate.body')}</p>
        {/if}
      </div>
    {/each}
  </div>
</section>

<section class="shell block stats">
  {#if data.downloads.byWeek}
    <div class="tabs">
      <input
        type="radio"
        name="stats-view"
        id="stats-week"
        checked={data.downloads.weekLeads}
      />
      <label for="stats-week">{t('stats-view-week')}</label>
      <input
        type="radio"
        name="stats-view"
        id="stats-release"
        checked={!data.downloads.weekLeads}
      />
      <label for="stats-release">{t('stats-view-release')}</label>
    </div>
  {/if}

  <div class="panels" class:single={!data.downloads.byWeek}>
    {#if data.downloads.byWeek}
      <div class="panel" data-panel="week">
        <div class="head">
          <h2>{t('stats-title-week')}</h2>
          <p class="tally">
            {t('stats-all-time', { count: data.downloads.byRelease.total })}
          </p>
        </div>
        <DownloadStats strip={data.downloads.byWeek} />
        <p class="note">{t('stats-note-week')} {t('stats-note')}</p>
      </div>
    {/if}

    <div class="panel" data-panel="release">
      <div class="head">
        <h2>{t('stats-title')}</h2>
        <p class="tally">
          {t('stats-all-time', { count: data.downloads.byRelease.total })}
        </p>
      </div>
      <DownloadStats strip={data.downloads.byRelease} />
      <p class="note">{t('stats-note')}</p>
    </div>
  </div>
</section>

<section id="packages" class="shell narrow block band">
  <h2>{t('download-packages')}</h2>
  <p class="prose">{t('download-packages.body')}</p>

  <div class="packages wide">
    {#each PACKAGES as pkg (pkg.id)}
      <article>
        <h3>{pkg.name} <span class="scope">{t(`${pkg.key}.scope`)}</span></h3>
        <pre><code>{pkg.commands.join('\n')}</code></pre>
        <p><Rich key="{pkg.key}.body" /></p>
        {#if pkg.caveat}
          <p class="caveat">{t(`${pkg.key}.caveat`)}</p>
        {/if}
        <p class="more">
          <a href={pkg.href} rel="noreferrer">{t(`${pkg.key}.link`)}</a>
        </p>
      </article>
    {/each}
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('download-cli')}</h2>
  <div class="prose">
    <p>{t('download-cli.body')}</p>
    <pre><code>rox ~/music/albums/loveless
rox --enqueue track.flac
rox ~/Downloads/nightfall.roxw
rox --portable</code></pre>
    <p><Rich key="download-cli.files" /></p>
    <p><Rich key="download-cli.flags" /></p>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('download-build')}</h2>
  <div class="prose">
    <p><Rich key="download-build.body" /></p>
  </div>
</section>

<style>
  .version {
    margin-top: var(--space-md);
    display: flex;
    flex-wrap: wrap;
    gap: var(--space-sm) var(--space-md);
    align-items: center;
    font-size: var(--step--1);
    color: var(--text-muted);
  }

  .version p {
    display: flex;
    flex-wrap: wrap;
    gap: var(--space-sm);
    align-items: baseline;
  }

  .intro:has(#channel-candidate:checked) :is(.version p, .upgrade)[data-channel='stable'],
  .intro:has(#channel-stable:checked) :is(.version p, .upgrade)[data-channel='candidate'] {
    display: none;
  }

  .upgrade {
    margin-top: var(--space-md);
  }

  .version strong {
    color: var(--text-bright);
    font-variant-numeric: tabular-nums;
  }

  .cards {
    display: grid;
    gap: var(--space-md);
    grid-template-columns: repeat(auto-fit, minmax(min(100%, 18rem), 1fr));
  }

  .intro:has(#channel-stable:checked) .panels .panel[data-channel='stable'],
  .intro:has(#channel-candidate:checked) .panels .panel[data-channel='candidate'] {
    visibility: visible;
    opacity: 1;
    pointer-events: auto;
  }

  article {
    display: flex;
    flex-direction: column;
    gap: var(--space-sm);
    background: var(--bg-panel);
    border: var(--hairline) solid var(--border);
    padding: var(--space-md);
    border-radius: var(--radius);
    /* Tabbing to a one-pixel radio parked in the top corner of the document
       scrolls the viewport up there, so each card holds its own. */
    position: relative;
  }

  /* enhance.js puts the detected OS on the root as data-platform. */
  :global(html[data-platform='linux']) article[data-platform-card='linux'],
  :global(html[data-platform='macos']) article[data-platform-card='macos'],
  :global(html[data-platform='windows']) article[data-platform-card='windows'] {
    border-color: var(--accent);
    background: color-mix(in srgb, var(--accent) 7%, var(--bg-panel));
  }

  .cards h2 {
    display: flex;
    align-items: center;
    gap: 0.55rem;
    font-size: var(--step-1);
    letter-spacing: -0.04em;
  }

  :global(html[data-platform='linux']) article[data-platform-card='linux'] :global(.wrap),
  :global(html[data-platform='macos']) article[data-platform-card='macos'] :global(.wrap),
  :global(html[data-platform='windows'])
    article[data-platform-card='windows']
    :global(.wrap) {
    color: var(--accent-text);
  }

  .gets {
    display: flex;
    flex-direction: column;
    gap: var(--space-xs);
  }

  .get {
    display: flex;
    align-items: center;
    gap: var(--space-sm);
    background: var(--accent);
    color: var(--text-on-accent);
    font-weight: 600;
    padding: 0.6em 1em;
    border-radius: var(--download-radius);
  }

  .get:hover {
    background: var(--accent-hover);
    color: var(--text-on-accent);
  }

  .size {
    margin-left: auto;
    font-size: var(--step--1);
    font-weight: 500;
    font-variant-numeric: tabular-nums;
    opacity: 0.75;
  }

  .filename code {
    display: block;
    font-size: 0.75rem;
    color: var(--text-muted);
    background: none;
    border: 0;
    padding: 0;
    overflow-wrap: anywhere;
  }

  .howto {
    color: var(--text-secondary);
    font-size: var(--step--1);
  }

  .howto ol {
    margin: 0;
    padding-left: 1.2rem;
  }

  /* Matched by position: a format's button, filename and steps are the nth
     child of their three wrappers. */
  .gets > :not(:first-child),
  .filename > :not(:first-child),
  .howto > :not(:first-child) {
    display: none;
  }

  article:has(.formats input:not(:first-of-type):checked)
    :is(.gets, .filename, .howto)
    > :first-child {
    display: none;
  }

  article:has(.formats input:nth-of-type(2):checked) .gets > :nth-child(2),
  article:has(.formats input:nth-of-type(3):checked) .gets > :nth-child(3),
  article:has(.formats input:nth-of-type(4):checked) .gets > :nth-child(4) {
    display: flex;
  }

  article:has(.formats input:nth-of-type(2):checked) :is(.filename, .howto) > :nth-child(2),
  article:has(.formats input:nth-of-type(3):checked) :is(.filename, .howto) > :nth-child(3),
  article:has(.formats input:nth-of-type(4):checked) :is(.filename, .howto) > :nth-child(4) {
    display: block;
  }

  .footnote,
  .caveat,
  .missing {
    margin-top: auto;
    padding-top: var(--space-sm);
    border-top: var(--hairline) solid var(--border);
    color: var(--text-faint);
    font-size: var(--step--1);
  }

  /* After the base rules above: the margin-top reset ties on specificity and
     has to win on order. */
  @supports (grid-template-rows: subgrid) {
    article {
      display: grid;
      grid-template-rows: subgrid;
      grid-row: span 6;
      row-gap: var(--space-sm);
    }

    .missing {
      grid-row: span 3;
    }

    .footnote,
    .caveat,
    .missing {
      /* The flex bottom-pinning would float short notes off their shared row. */
      margin-top: 0;
    }
  }

  .head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: baseline;
    gap: var(--space-sm) var(--space-md);
    margin-bottom: var(--space-md);
  }

  .stats .head h2 {
    margin-bottom: 0;
  }

  .tally {
    font-size: var(--step--1);
    font-variant-numeric: tabular-nums;
    color: var(--text-bright);
  }

  .tabs {
    display: flex;
    flex-wrap: wrap;
    margin-bottom: var(--space-md);
  }

  /* Not display: none, so the radios stay focusable by keyboard. */
  .tabs input {
    position: absolute;
    width: 1px;
    height: 1px;
    opacity: 0;
    pointer-events: none;
  }

  .tabs.channel {
    margin-bottom: 0;
  }

  .tabs.channel label {
    padding: 0.25rem 0.75rem;
  }

  .tabs.formats {
    margin-bottom: 0;
  }

  .tabs.formats label {
    padding: 0.25rem 0.6rem;
  }

  .tabs.formats input:checked + label {
    background: var(--bg-control);
  }

  .tabs label {
    padding: 0.45rem var(--space-md);
    border: var(--hairline) solid var(--border);
    color: var(--text-secondary);
    font-size: var(--step--1);
    cursor: pointer;
  }

  .tabs label:first-of-type {
    border-radius: var(--download-radius) 0 0 var(--download-radius);
  }

  .tabs label:last-of-type {
    border-radius: 0 var(--download-radius) var(--download-radius) 0;
  }

  .tabs label:not(:first-of-type) {
    margin-left: calc(var(--hairline) * -1);
  }

  .tabs label:hover {
    color: var(--text-bright);
  }

  .tabs input:checked + label {
    /* Relative so the checked button's border paints over its neighbour's. */
    position: relative;
    background: var(--bg-panel);
    border-color: var(--accent);
    color: var(--text-bright);
  }

  /* Focus has to show on the label, since the input it belongs to is invisible. */
  .tabs input:focus-visible + label {
    outline: 2px solid var(--accent);
    outline-offset: -2px;
  }

  .panels {
    display: grid;
  }

  /* The cards sit on the opening's plate, across the full width under the
     lede's indent. */
  .intro .panels {
    margin: clamp(36px, 3.6vw, 64px) 0 0;
  }

  .panel {
    grid-area: 1 / 1;
    visibility: hidden;
    opacity: 0;
    pointer-events: none;
  }

  /* `.single` is the no-history case, with no tabs. */
  .panels.single .panel,
  .tabs:has(#stats-week:checked) ~ .panels .panel[data-panel='week'],
  .tabs:has(#stats-release:checked) ~ .panels .panel[data-panel='release'] {
    visibility: visible;
    opacity: 1;
    pointer-events: auto;
  }

  .note {
    margin-top: var(--space-md);
    font-size: var(--step--1);
    color: var(--text-faint);
  }

  .panel[data-channel] .note {
    color: var(--text-secondary);
  }

  .packages {
    display: grid;
    gap: var(--space-md);
    margin-top: var(--space-lg);
    grid-template-columns: repeat(auto-fit, minmax(min(100%, 22rem), 1fr));
  }

  .packages article {
    display: flex;
    flex-direction: column;
    gap: var(--space-sm);
    background: var(--bg-panel);
    border: var(--hairline) solid var(--border);
    padding: var(--space-md);
  }

  .packages h3 {
    display: flex;
    flex-wrap: wrap;
    align-items: baseline;
    gap: 0.5rem;
    font-size: var(--step-1);
  }

  .scope {
    color: var(--text-muted);
    font-size: var(--step--1);
    font-weight: 400;
  }

  .packages pre {
    background: var(--bg-root);
  }

  .packages p {
    color: var(--text-secondary);
    font-size: var(--step--1);
  }

  .more {
    margin-top: auto;
    padding-top: var(--space-xs);
  }
</style>
