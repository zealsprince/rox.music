<script lang="ts">
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight, AudioWaveform, Disc3, Infinity as Gapless, MicVocal, RadioTower, Server, Tags, Terminal } from '@lucide/svelte'

  const { t, href } = i18n()

  // Eight tasks in four pairs. A task's value is the question, `.body` the
  // answer and `.link` the page that goes further. The icon names the task's
  // subject.
  const GROUPS = [
    {
      key: 'home-guides-group.library',
      topics: [
        { key: 'home-guide-tags', path: '/mp3tag-alternative', icon: Tags },
        { key: 'home-guide-ear', path: '/musicbee-alternative', icon: AudioWaveform },
      ],
    },
    {
      key: 'home-guides-group.albums',
      topics: [
        { key: 'home-guide-cue', path: '/cue-sheets', icon: Disc3 },
        { key: 'home-guide-gapless', path: '/replaygain', icon: Gapless },
      ],
    },
    {
      key: 'home-guides-group.sources',
      topics: [
        { key: 'home-guide-server', path: '/stream', icon: Server },
        { key: 'home-guide-radio', path: '/stream', icon: RadioTower },
      ],
    },
    {
      key: 'home-guides-group.programs',
      topics: [
        { key: 'home-guide-stream', path: '/setups', icon: MicVocal },
        { key: 'home-guide-script', path: '/control', icon: Terminal },
      ],
    },
  ]
</script>

<section id="guides">
  <header>
    <h2>{t('home-guides')}</h2>
    <a class="onward plain" href={href('/more')}>
      {t('home-guides-more')}
      <ArrowUpRight size={17} aria-hidden="true" />
    </a>
  </header>

  <div class="groups">
    {#each GROUPS as group (group.key)}
      <div class="group">
        <h3>{t(group.key)}</h3>

        {#each group.topics as topic (topic.key)}
          <article>
            <h4><topic.icon class="glyph" strokeWidth={1.75} aria-hidden="true" />{t(topic.key)}</h4>
            <p>{t(`${topic.key}.body`)}</p>
            <a class="plain" href={href(topic.path)}>
              <span>{t(`${topic.key}.link`)}</span>
              <ArrowUpRight size={18} aria-hidden="true" />
              <span class="path">{href(topic.path)}</span>
            </a>
          </article>
        {/each}
      </div>
    {/each}
  </div>
</section>

<style>
  section {
    padding: calc(clamp(64px, 7vw, 150px) + var(--blend, 0px)) var(--edge) clamp(64px, 7vw, 150px);
    background: var(--bg-tint);
    color: var(--text-bright);
  }

  header {
    display: flex;
    flex-wrap: wrap;
    align-items: end;
    justify-content: space-between;
    gap: 20px 40px;
    padding-bottom: clamp(24px, 2.4vw, 44px);
  }

  h2 {
    color: inherit;
    font: 720 min(5.5vw, 128px) / 1.03 var(--font-display);
    font-variation-settings: 'wdth' 82;
    letter-spacing: -0.055em;
    margin-left: -0.04em;
  }

  header .onward {
    margin-bottom: 0.6em;
  }

  /* Four pairs across. Subgrid lines the titles, answers and links up from
     one column to the next, whatever each answer's length. */
  .groups {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    border-top: 2px solid currentcolor;
  }

  .group {
    display: grid;
    grid-row: span 7;
    grid-template-rows: subgrid;
    padding: 0 clamp(16px, 1.5vw, 30px);
    border-left: 1px solid var(--border);
  }

  .group:first-child {
    padding-left: 0;
    border-left: 0;
  }

  .group:last-child {
    padding-right: 0;
  }

  h3 {
    padding: 16px 0 24px;
    color: var(--accent-text);
    font: 500 12px / 1.4 var(--font-mono);
    letter-spacing: 0.06em;
    text-transform: uppercase;
  }

  article {
    display: grid;
    grid-row: span 3;
    grid-template-rows: subgrid;
    padding-bottom: clamp(26px, 2.6vw, 50px);
  }

  article + article {
    padding-top: clamp(22px, 2vw, 36px);
    border-top: 1px solid var(--border);
  }

  h4 {
    color: inherit;
    font: 700 clamp(21px, 1.5vw, 29px) / 1.12 var(--font-display);
    font-variation-settings: 'wdth' 84;
    letter-spacing: -0.04em;
    text-wrap: balance;
  }

  /* Sized off the heading so it scales with it. */
  h4 :global(.glyph) {
    display: block;
    width: 1.3em;
    height: 1.3em;
    margin: 0 0 0.55em -0.06em;
    color: var(--accent-text);
  }

  p {
    margin: 0.95em 0 1.3em;
    color: var(--text);
    font-size: clamp(15px, 0.98vw, 18px);
    line-height: 1.55;
  }

  /* The destination: what the page covers, then where it lives. Every box
     fills the shared row, so a label that wraps doesn't make its box the odd
     one out, and the path stays on the bottom edge. */
  article a {
    display: grid;
    grid-template-columns: 1fr auto;
    align-content: space-between;
    gap: 6px 12px;
    padding: 12px 14px 13px;
    border: 1px solid var(--border-light);
    color: inherit;
    font-weight: 600;
    transition:
      background-color 0.25s ease,
      border-color 0.25s ease,
      color 0.25s ease;
  }

  article a :global(svg) {
    transition: transform 0.25s ease;
  }

  article a:is(:hover, :focus-visible) {
    border-color: var(--accent);
    background: var(--accent);
    color: var(--text-on-accent);
  }

  article a:is(:hover, :focus-visible) :global(svg) {
    transform: translate(2px, -2px);
  }

  .path {
    grid-column: 1 / -1;
    overflow: hidden;
    color: var(--text-muted);
    font: 400 12px / 1.3 var(--font-mono);
    text-overflow: ellipsis;
    white-space: nowrap;
    transition: color 0.25s ease;
  }

  article a:is(:hover, :focus-visible) .path {
    color: inherit;
  }

  @media (max-width: 1250px) {
    .groups {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .group:nth-child(odd) {
      padding-left: 0;
      border-left: 0;
    }

    .group:nth-child(even) {
      padding-right: 0;
    }

    .group:nth-child(n + 3) {
      border-top: 2px solid currentcolor;
    }
  }

  @media (max-width: 850px) {
    h2 {
      font-size: min(9vw, 60px);
    }
  }

  @media (max-width: 640px) {
    .groups {
      grid-template-columns: 100%;
    }

    .group {
      padding-inline: 0;
      border-left: 0;
    }

    .group + .group {
      border-top: 2px solid currentcolor;
    }
  }
</style>
