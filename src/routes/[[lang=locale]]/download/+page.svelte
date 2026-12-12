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

  // Shared between the meta description and the WebPage node, so the two can't
  // drift into describing the same URL two different ways.
  const TITLE = t('download-title')
  const DESCRIPTION = t('download-title.description')

  const assetFor = (release: Release, id: string) => release.assets.find(a => a.platform === id)

  // Every artifact the platform ships in this release, in the order the chip
  // strip lists them. The lead format is first and is the one the card opens
  // on: Windows leads with the installer while the zip stays the canonical
  // asset the hero button hands out, and Linux leads with its tarball. Both
  // channels run the same resolver over their own release, so the two can't
  // disagree about which artifact a platform gets.
  //
  // Alts are matched back to their entry by suffix rather than by position,
  // since a release that predates one of them carries fewer assets than the
  // platform declares and a zip through the list would slide the labels along.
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

  // The long form, in the reader's language and in the reader's order: "8
  // February 2026" and "8. Februar 2026" are the same date and neither is a
  // format the other one parses.
  const longDate = (iso: string): string =>
    new Intl.DateTimeFormat(info.htmlLang, {
      dateStyle: 'long',
      timeZone: 'UTC',
    }).format(new Date(iso))

  // A release on a later major than the bridge converts the data folder it
  // opens, and v1 can't read the converted copy. Its channel carries the
  // upgrade notice. A v1 release never does.
  const majorOf = (version: string): number => parseVersion(version)?.core[0] ?? 0
  const crosses = (release: Release): boolean =>
    majorOf(release.version) > majorOf(BRIDGE_VERSION)

  // The two channels the page can show. The candidate only exists while one
  // outranks the stable build, so most of the time this is a list of one and
  // the switcher stays off the page.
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
  <!--
    The version line and the cards both follow the channel. Same radio
    switcher as the stats below: the inputs are the state, :has() on this
    section picks which version line and which card grid shows, and none of
    it needs JavaScript. With no candidate there is one channel, one line and
    no buttons to pick between.
  -->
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
  <!--
    Above the cards rather than under them, since it has to be read before the
    download. It follows the channel the same way the version line does, so it
    only shows while a release that converts the data folder is the one picked.
  -->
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
</section>

<!--
  One grid per channel, stacked into the same cell so switching doesn't move
  the stats below. The candidate's grid is absent the rest of the time, which
  is most of it: the loader only hands one over while it outranks the stable
  release, so the day the release ships this goes back to a single grid.
-->
<div class="shell panels" class:single={!data.candidate}>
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
              The format picker, and the card's whole state. Same radio
              switcher as the channel and the stats strips: the inputs hold the
              pick, the labels are the chips, and :has() further down swaps the
              button, the filename and the steps to match. No JavaScript, which
              this site has to mean literally.

              Its own row rather than a corner of the header: Linux's four
              chips are wider than any card, so beside the name they wrapped and
              left every other card centring its name in a two-line track.

              The wrapper stays on a card with nothing to pick between, because
              the subgrid below spans a fixed six rows and a card short one
              child would slide the rest up out of line.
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
              <!--
                Every format's button, filename and steps are in the page; the
                strip above decides which one of each is on screen. Each row is
                its own wrapper because the subgrid below spans a fixed five
                rows per card, and the three have to line up across cards.
              -->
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
                  <!-- Numbered only where the steps are a sequence. One line
                       under a chip that already names the format is a
                       sentence, and "1." in front of it reads as a list with
                       the rest of it missing. -->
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

<section class="shell block stats">
  <!--
    Same radio switcher the workspaces page runs on: the inputs hold the state,
    the labels are the buttons, and :has() drives which panel shows. No
    JavaScript, which this site has to mean literally, and the radio group brings
    keyboard arrow navigation and screen reader semantics with it.

    Only rendered once there is a week to switch to. Before that the release
    panel is the whole section and a button group of one would be furniture.
  -->
  {#if data.downloads.byWeek}
    <!-- Week leads only past half a year of snapshots. Before that it is there
         to be picked but a handful of recent weeks says less about the project
         than every release it has shipped. -->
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
        <!-- Both caveats on one line. The week sentence lives here rather than
             under the section, so it is absent when you are looking at
             releases and there are no weeks to explain. -->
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

<section id="packages" class="shell block">
  <h2>{t('download-packages')}</h2>
  <p class="prose">{t('download-packages.body')}</p>

  <div class="packages">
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

<section class="shell block">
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

<section class="shell block">
  <h2>{t('download-build')}</h2>
  <div class="prose">
    <p><Rich key="download-build.body" /></p>
  </div>
</section>

<style>
  .intro {
    padding-block: var(--space-xl) var(--space-lg);
  }

  h1 {
    font-size: var(--step-4);
  }

  .lede {
    margin-top: var(--space-md);
    font-size: var(--step-1);
    color: var(--text-secondary);
  }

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

  /* Only the picked channel's line and notice render; the other stays out of
     the flow, so whichever one is showing sits right after the switcher. */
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

  /* The switcher lives in the intro, so the grids answer to it from the next
     section over. The stacking and the no-candidate `.single` case share the
     stats section's rules further down. */
  .intro:has(#channel-stable:checked) + .panels .panel[data-channel='stable'],
  .intro:has(#channel-candidate:checked) + .panels .panel[data-channel='candidate'] {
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
    /* The format radios are in the layout but a pixel across, and a page with
       six of them wants them parked in their own card rather than all in the
       document's top corner, where tabbing to one throws the viewport up
       there. */
    position: relative;
  }

  /* enhance.js puts the detected OS on the root, and the matching card lifts. */
  :global(html[data-platform='linux']) article[data-platform-card='linux'],
  :global(html[data-platform='macos']) article[data-platform-card='macos'],
  :global(html[data-platform='windows']) article[data-platform-card='windows'] {
    border-color: var(--accent);
    background: color-mix(in srgb, var(--accent) 7%, var(--bg-panel));
  }

  h2 {
    display: flex;
    align-items: center;
    gap: 0.55rem;
    font-size: var(--step-1);
  }

  /* The card is the detected platform: its mark takes the accent too. */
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
    border-radius: var(--radius);
  }

  .get:hover {
    background: var(--accent-hover);
    color: var(--text-on-accent);
  }

  .size {
    /* Icon and label sit left, the size pushes to the right edge. */
    margin-left: auto;
    font-size: var(--step--1);
    font-weight: 500;
    font-variant-numeric: tabular-nums;
    opacity: 0.75;
  }

  .filename code {
    /* One filename per line, in the same order as the buttons above. */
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

  /* The chip strip is the card's state and these three rows follow it. A card
     opens on its first format, and a single-format card has no strip and stops
     there. Picking any other chip hides the first of each row and shows the one
     standing in for it, matched by position: a format's button, filename and
     steps are the nth child of their three wrappers. */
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

  /* Side by side, each card's sections should sit on the same rows: name,
     chips, button, filename, steps, footnote. Subgrid shares the row tracks
     across cards, and cards that wrap to their own line get their own tracks,
     so mobile is unaffected. Kept
     after the base rules above, since the margin-top reset ties on
     specificity and has to win on order. */
  @supports (grid-template-rows: subgrid) {
    article {
      display: grid;
      grid-template-rows: subgrid;
      grid-row: span 6;
      row-gap: var(--space-sm);
    }

    .missing {
      /* Stands in for the button, filename and steps rows when a build is
         absent. */
      grid-row: span 3;
    }

    .footnote,
    .caveat,
    .missing {
      /* The flex bottom-pinning would float short notes off their shared row
         and misalign the rules. The track already puts them level. */
      margin-top: 0;
    }
  }

  /* Baseline rather than centre: the heading and the total are different sizes,
     and aligning their boxes would leave the number floating against the cap
     height of the h2 beside it. */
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

  /* A segmented control rather than the workspaces page's attached tabs: nothing
     hangs off the bottom of this strip, so the buttons collapse their shared
     border instead of merging into a panel edge. */
  .tabs {
    display: flex;
    flex-wrap: wrap;
    margin-bottom: var(--space-md);
  }

  /* The radios are the state, not the interface. Kept in the layout rather than
     display: none so they stay focusable and reachable by keyboard. */
  .tabs input {
    position: absolute;
    width: 1px;
    height: 1px;
    opacity: 0;
    pointer-events: none;
  }

  /* Inline with the version line, so it drops the strip's bottom margin and
     tightens up to the text beside it. */
  .tabs.channel {
    margin-bottom: 0;
  }

  .tabs.channel label {
    padding: 0.25rem 0.75rem;
  }

  /* Tighter than the strips above. These are the card's small print next to
     the button under them, and Linux fits four across a card with them. */
  .tabs.formats {
    margin-bottom: 0;
  }

  .tabs.formats label {
    padding: 0.25rem 0.6rem;
  }

  /* The strips elsewhere sit on the root and raise themselves to panel when
     checked. This one is already on a panel, so it borrows the palette's
     control surface instead and keeps its edge against the detected
     platform's tinted card too. */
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

  /* Labels are the only element of their type in here, so the pair share one
     hairline instead of drawing two next to each other. */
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

  /* Both panels stack into one grid cell, so switching never changes the page
     height and the packages section below it doesn't jump. */
  .panel {
    grid-area: 1 / 1;
    visibility: hidden;
    opacity: 0;
    pointer-events: none;
  }

  /* `.single` is the no-history case, where there are no tabs to check and the
     release panel is the section on its own. */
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

  /* Under the candidate's cards rather than above them, so the two grids
     start on the same line and only the pre-release view carries the
     explanation. */
  .panel[data-channel] .note {
    color: var(--text-secondary);
  }

  .block {
    padding-block: var(--space-xl) 0;
  }

  .block h2 {
    font-size: var(--step-2);
    margin-bottom: var(--space-md);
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

  /* Pushes the source link to the bottom so cards of different heights still
     line their links up. */
  .more {
    margin-top: auto;
    padding-top: var(--space-xs);
  }
</style>
