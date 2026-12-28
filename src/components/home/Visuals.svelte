<script lang="ts">
  import { base } from '$app/paths'
  import Rich from '$components/Rich.svelte'
  import { WORKSPACE_COUNT, WORKSPACES } from '$data/workspaces'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight } from '@lucide/svelte'
  import CanvasFigure from './CanvasFigure.svelte'
  import GlassFigure from './GlassFigure.svelte'
  import MilkdropFigure from './MilkdropFigure.svelte'

  const { t, href } = i18n()

  // `mark` is the small mono label on the footage's frame: a file extension or
  // a name from rox, never a word that needs translating. A `picture` runs in
  // under the story and fades there. A `diagram` has labels of its own, so it
  // starts where the story ends.
  const TABS = [
    { id: 'renderers', label: t('home-renderers'), mark: '.roxr', kind: 'picture' },
    { id: 'canvas', label: t('home-canvas'), mark: '.roxo', kind: 'diagram' },
    { id: 'milkdrop', label: t('home-milkdrop'), mark: '.milk', kind: 'picture' },
    { id: 'theming', label: t('home-theming'), mark: '.roxw', kind: 'diagram' },
    { id: 'shaders', label: t('home-shaders'), mark: '.wgsl', kind: 'diagram' },
  ]

  const pad = (n: number): string => String(n).padStart(2, '0')

  const shots = `${base}/screenshots/`
</script>

{#snippet film(name: string, alt: string, tinted = false)}
  <div class="film" class:tinted data-dither={tinted ? '' : undefined} style:background-image="url({base}/home/{name}-poster.webp)">
    <video
      muted
      loop
      playsinline
      preload="none"
      poster="{base}/home/{name}-poster.webp"
      aria-label={alt}
      data-play-in-view
    >
      <source src="{base}/home/{name}.mp4" type="video/mp4" />
    </video>
  </div>
{/snippet}

{#snippet more(path: string, label: string)}
  <a class="onward plain" href={path}>
    {label}
    <ArrowUpRight size={17} aria-hidden="true" />
  </a>
{/snippet}

<!--
  Five panes, each a capture from rox beside its story. Without the script the
  tab row is hidden and the panes run one under another.
-->
<section id="visuals" aria-label={t('home-composition')}>
  <span class="vertical" aria-hidden="true">{t('home-composition')}</span>

  <div class="tab-row" role="tablist" aria-label={t('home-composition.tabs')} data-tabs>
    {#each TABS as tab, i (tab.id)}
      <button
        type="button"
        role="tab"
        id="compose-{tab.id}"
        aria-selected={i === 0}
        aria-controls="compose-panel-{tab.id}"
        tabindex={i === 0 ? 0 : -1}
      >{tab.label}</button>
    {/each}
  </div>

  <div class="tab-stack">
    {#each TABS as tab, i (tab.id)}
      <div
        class="slide tab-pane"
        class:current={i === 0}
        id="compose-panel-{tab.id}"
        role="tabpanel"
        aria-labelledby="compose-{tab.id}"
      >
        <div class="story">
          {#if tab.id === 'renderers'}
            <h2>{t('home-renderers.title')}</h2>
            <p>{t('home-renderers.body')}</p>
            {@render more(`${href('/plugins')}#renderers`, t('home-renderers.more'))}
          {:else if tab.id === 'canvas'}
            <h2>{t('home-canvas.title')}</h2>
            <p>{t('home-canvas.body')}</p>
            {@render more(href('/music-visualizer'), t('home-visuals-more'))}
          {:else if tab.id === 'milkdrop'}
            <h2>{t('home-milkdrop.title')}</h2>
            <p>{t('home-milkdrop.body')}</p>
            <p>{t('home-milkdrop.packs')}</p>
            {@render more(href('/music-visualizer'), t('home-visuals-more'))}
          {:else if tab.id === 'theming'}
            <h2>{t('home-theming.title')}</h2>
            <p>{t('home-theming.body', { count: WORKSPACE_COUNT })}</p>
            <p><Rich key="home-theming.share" /></p>
            {@render more(href('/setups'), t('home-theming.more'))}
          {:else}
            <h2>{t('home-shaders.title')}</h2>
            <p>{t('home-shaders.body')}</p>
            {@render more(href('/music-visualizer'), t('home-visuals-more'))}
          {/if}
        </div>

        <figure class="plate" data-kind={tab.kind} class:milkdrop={tab.id === 'milkdrop'} class:theming={tab.id === 'theming'}>
          <figcaption aria-hidden="true">
            <span>{pad(i + 1)}/{pad(TABS.length)}</span>
            <span lang="en">{tab.mark}</span>
          </figcaption>

          <div class="frame">
            {#if tab.id === 'renderers'}
              {@render film('ember', t('home-renderers.alt'), true)}
            {:else if tab.id === 'canvas'}
              <CanvasFigure />
            {:else if tab.id === 'milkdrop'}
              <MilkdropFigure />
            {:else if tab.id === 'theming'}
              <ul class="looks" aria-label={t('home-theming.grid')}>
                {#each WORKSPACES as look (look.id)}
                  <li>
                    <button type="button" disabled data-preview-look={look.id} aria-pressed={look.id === 'default'}>
                      <picture>
                        <source data-light media="(prefers-color-scheme: light)" srcset="{shots}{look.id}-light-640.webp" />
                        <source srcset="{shots}{look.id}-dark-640.avif" type="image/avif" />
                        <img src="{shots}{look.id}-dark-640.webp" alt="" width="640" height="396" loading="lazy" decoding="async" />
                      </picture>
                      <span lang="en">{look.name}</span>
                    </button>
                  </li>
                {/each}
              </ul>
            {:else}
              <GlassFigure />
            {/if}
          </div>
        </figure>
      </div>
    {/each}
  </div>
</section>

<style>
  section {
    --stage-paper: #050505;
    --stage-surface: var(--stage-paper);
    --pad-r: max(7vw, var(--edge));
    --pad-b: clamp(56px, 5.5vw, 132px);

    position: relative;
    isolation: isolate;
    overflow: hidden;
    padding: calc(clamp(48px, 5vw, 120px) + var(--blend, 0px)) var(--pad-r) calc(var(--pad-b) + var(--blend, 0px)) var(--edge);
    background: var(--stage-paper);
    color: var(--text-bright);
  }

  :global(html.light) section {
    --stage-paper: #fff;
    --stage-surface: #fff;
  }

  .vertical {
    position: absolute;
    top: 50%;
    right: 1vw;
    color: var(--accent);
    translate: 0 -50%;
  }

  .tab-row {
    --tab-ink: var(--accent);
  }

  .slide {
    position: relative;
    display: grid;
    grid-template-areas: 'story plate';
    grid-template-columns: minmax(0, 40fr) minmax(0, 56fr);
    align-items: center;
    gap: 4%;
  }

  /* The plate sits under the panes, so they let pointers through to it. */
  .tab-stack {
    pointer-events: none;
  }

  .story,
  .plate {
    pointer-events: auto;
  }

  /* Holds the pane at the height a 16:9 frame and its caption gave it, now
     that the figure is out of the flow. The section mustn't grow. */
  .slide::after {
    content: '';
    grid-area: plate;
    align-self: start;
    aspect-ratio: 16 / 9;
    margin-top: calc(clamp(10px, 0.72vw, 13px) * 1.2 + 8px);
  }

  .story {
    grid-area: story;
    min-width: 0;
  }

  h2 {
    color: inherit;
    font: 720 min(3.2vw, 76px) / 1.03 var(--font-display);
    font-variation-settings: 'wdth' 82;
    letter-spacing: -0.055em;
    margin-left: -0.04em;
  }

  .story p {
    max-width: 42ch;
    margin-block: 1em;
    color: var(--text);
    font-size: clamp(15px, 1.08vw, 21px);
  }

  /* Positioned so a look that draws a shadow under it (Critters) sizes it to
     the link, not the pane. */
  .story .onward {
    position: relative;
    color: var(--accent-text);
  }

  /* ── The plate ── */

  /*
    The figure is the section's picture. It runs out of its column to the
    vertical title and the section's bottom edge, behind the story.
    The safe rect is where the old frame was:
    what has to be read stays inside it, and only picture runs past it.
  */
  .plate {
    --bleed-t: 1.6vw;
    --bleed-r: calc(var(--pad-r) - var(--rail));
    --bleed-b: calc(var(--pad-b) + var(--blend, 0px));
    --from: 27%;
    --safe-l: 26%;
    --fade-t: 3vw;
    --safe-t: var(--bleed-t);
    --safe-r: var(--bleed-r);
    --safe-b: var(--bleed-b);

    position: absolute;
    z-index: -1;
    inset: calc(-1 * var(--bleed-t)) calc(-1 * var(--bleed-r)) calc(-1 * var(--bleed-b)) var(--from);
    margin: 0;
  }

  /* Without the script every pane is laid out one under the next, so a plate
     keeps to its own pane. */
  :global(html:not(.js)) .plate {
    --bleed-t: 0px;
    --bleed-b: 0px;
  }

  /* Under 1280 the story fills its column, so the picture starts later. */
  @media (max-width: 1279px) {
    .plate {
      --from: 32%;
      --safe-l: 22%;
    }
  }

  .plate.theming {
    --from: 43.5%;
    --safe-l: 4%;
  }

  /* Labels can't sit under body text, so a diagram starts at the story's edge
     and only softens there. */
  .plate[data-kind='diagram'] {
    --from: 43.5%;
    --safe-l: 4%;
    --fade-t: 0px;
  }

  figcaption {
    position: absolute;
    z-index: 3;
    top: calc(var(--safe-t) - 1.9em);
    right: var(--safe-r);
    left: var(--safe-l);
    display: flex;
    justify-content: space-between;
    padding: 0 2px;
    color: var(--text-muted);
    font: 500 clamp(10px, 0.72vw, 13px) var(--font-mono);
    letter-spacing: 0.08em;
    text-transform: uppercase;
  }

  /* The mask is the scrim. Where a picture runs under the story it stays
     below a sixth of its strength until it's past the text. */
  .frame {
    position: absolute;
    inset: 0;
    isolation: isolate;
    overflow: hidden;
    background: var(--stage-surface);
    mask-image:
      linear-gradient(
        to right,
        transparent,
        rgb(0 0 0 / 0.05) calc(var(--safe-l) * 0.3),
        rgb(0 0 0 / 0.15) calc(var(--safe-l) * 0.55),
        rgb(0 0 0 / 0.38) calc(var(--safe-l) * 0.7),
        rgb(0 0 0 / 0.66) calc(var(--safe-l) * 0.82),
        rgb(0 0 0 / 0.88) calc(var(--safe-l) * 0.92),
        #000 var(--safe-l),
        #000 calc(100% - var(--bleed-r)),
        rgb(0 0 0 / 0.3)
      ),
      linear-gradient(transparent calc(var(--bleed-t) - 4px), #000 calc(var(--bleed-t) + var(--fade-t)));
    mask-composite: intersect;
  }

  .frame :global(.depth) {
    position: absolute;
    inset: var(--safe-t) var(--safe-r) var(--safe-b) var(--safe-l);
    width: auto;
    height: auto;
    overflow: visible;
  }

  /* Feather the canvas itself so it blends with the section beneath it. */
  .frame:has(:global(.glass)) {
    background: transparent;
    mask-image:
      linear-gradient(to right, transparent, black 13% 89%, transparent),
      linear-gradient(transparent, black 12% 76%, transparent);
    mask-composite: intersect;
  }

  .film,
  video {
    display: block;
    width: 100%;
    height: 100%;
  }

  /* play() takes the poster down before the first frame has decoded, and the
     video draws nothing in between. The same still sits behind it here, so
     that gap shows the still instead of the bare plate. */
  .film {
    position: relative;
    background: center / cover no-repeat;
  }

  .film :global(canvas) {
    position: absolute;
    inset: 0;
    display: none;
    width: 100%;
    height: 100%;
    image-rendering: pixelated;
  }

  video {
    max-width: none;
    object-fit: cover;
  }

  /* The Ember master is brightness alone. Over a plate of the look's colour,
     the luminosity blend keeps every step of that brightness and takes its hue
     from the look, where a multiply would crush the highlights. The blend is on
     the wrapper so the still and the footage go through it as one layer. */
  .frame:has(.film.tinted) {
    background: var(--look);
  }

  .film.tinted {
    mix-blend-mode: luminosity;
  }

  /* Reverse only the monochrome footage. The luminosity blend above
     still takes its hue from the workspace after the inversion. */
  :global(html.light) .film.tinted {
    filter: invert(1);
  }

  /* On Critters home.js draws the footage in the look's two inks, so the
     blend and the inversion come off. */
  :global(html.js[data-look='critters']) .film:global(.dithered) {
    mix-blend-mode: normal;
    filter: none;
  }

  .film:global(.dithered) :global(canvas) {
    display: block;
  }

  /* ── Theming ── */

  .theming .frame {
    background: transparent;
    mask-image: none;
  }

  .looks {
    position: absolute;
    inset: var(--safe-t) var(--safe-r) var(--safe-b) var(--safe-l);
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    grid-template-rows: repeat(3, minmax(0, 1fr));
    gap: 3px;
    margin: 0;
    padding: 0;
    list-style: none;
  }

  .looks button {
    position: relative;
    display: block;
    width: 100%;
    height: 100%;
    padding: 0;
    overflow: hidden;
    border: 0;
    background: var(--bg-root);
    color: var(--text-bright);
    text-align: left;
  }

  .looks button:enabled {
    cursor: pointer;
  }

  .looks img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: center;
    opacity: 0.76;
  }

  .looks button:is(:hover, :focus-visible, [aria-pressed='true']) img {
    opacity: 1;
  }

  .looks button::after {
    content: '';
    position: absolute;
    inset: 0;
    border: 1px solid transparent;
    pointer-events: none;
  }

  .looks button:enabled:hover::after {
    border-color: color-mix(in srgb, var(--accent-text) 65%, var(--text-bright));
  }

  .looks button[aria-pressed='true']::after {
    border: 2px solid var(--accent-text);
  }

  .looks button:focus-visible {
    outline: 2px solid var(--text-bright);
    outline-offset: -4px;
    z-index: 1;
  }

  .looks span {
    position: absolute;
    top: 0;
    left: 0;
    padding: 3px 7px;
    background: var(--bg-root);
    color: inherit;
    font: 500 clamp(9px, 0.66vw, 12px) var(--font-mono);
  }

  .looks button[aria-pressed='true'] span {
    background: var(--accent);
    color: var(--text-on-accent);
  }

  @media (min-width: 951px) {
    .plate.milkdrop {
      --from: 39%;
      --safe-l: 13%;
      --bleed-b: min(2vw, var(--pad-b));
    }
  }

  .milkdrop .frame {
    background: transparent;
    mask-image: none;
  }

  @media (max-width: 950px) {
    section {
      padding-inline: var(--edge);
    }

    .slide {
      grid-template-areas: 'plate' 'story';
      grid-template-columns: minmax(0, 1fr);
      gap: 28px;
    }

    .slide::after {
      display: none;
    }

    /* Edge to edge, in the flow, at 16:9. */
    .plate,
    .plate[data-kind='diagram'],
    .plate.theming {
      --bleed-t: 0px;
      --bleed-r: 0px;
      --bleed-b: 0px;
      --safe-l: 0px;

      position: relative;
      z-index: auto;
      inset: auto;
      grid-area: plate;
      aspect-ratio: 16 / 9;
      margin-inline: calc(-1 * var(--edge));
    }

    .frame {
      mask-image: none;
    }

    figcaption {
      display: none;
    }

    .looks {
      inset: 0;
    }

    h2 {
      font-size: min(8vw, 56px);
    }

    .story p {
      font-size: 16px;
    }

    .vertical {
      display: none;
    }
  }
</style>
