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
  <video
    class:tinted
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
            <p><Rich key="home-renderers.ember" /></p>
            {@render more(`${href('/plugins')}#renderers`, t('home-renderers.more'))}
          {:else if tab.id === 'canvas'}
            <h2>{t('home-canvas.title')}</h2>
            <p>{t('home-canvas.body')}</p>
            <p>{t('home-canvas.built')}</p>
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
            <p>{t('home-shaders.glass')}</p>
            {@render more(href('/music-visualizer'), t('home-visuals-more'))}
          {/if}
        </div>

        <figure class="plate" data-kind={tab.kind}>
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
                  <li data-look-id={look.id}>
                    <picture>
                      <source srcset="{shots}{look.id}-dark-640.avif" type="image/avif" />
                      <img src="{shots}{look.id}-dark-640.webp" alt="" width="640" height="396" loading="lazy" decoding="async" />
                    </picture>
                    <span lang="en">{look.name}</span>
                  </li>
                {/each}
              </ul>
            {:else}
              <img class="ambient" src="{base}/home/glass-still.webp" alt="" width="1600" height="900" loading="lazy" decoding="async" />
              <GlassFigure />
            {/if}
          </div>
        </figure>
      </div>
    {/each}
  </div>
</section>

<style>
  /* Dark in both themes. The footage is the light source here. */
  section {
    --rule: rgb(255 255 255 / 0.16);
    --pad-r: max(7vw, var(--edge));
    --pad-b: clamp(56px, 5.5vw, 132px);

    position: relative;
    isolation: isolate;
    overflow: hidden;
    padding: clamp(48px, 5vw, 120px) var(--pad-r) var(--pad-b) var(--edge);
    background: #050505;
    color: #f4f3ef;
  }

  .vertical {
    position: absolute;
    top: 50%;
    right: 1vw;
    color: var(--look);
    translate: 0 -50%;
  }

  /* The shared row takes its rule and idle tabs from the page's palette, which
     is light on a light page. This section stays dark. */
  .tab-row {
    --tab-ink: var(--look);

    border-color: var(--rule);
  }

  .tab-row button {
    color: #a9a7a3;
  }

  .tab-row button:hover {
    color: #fff;
  }

  .tab-row button[aria-selected='true'] {
    color: var(--look);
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
    color: #d7d5d3;
    font-size: clamp(15px, 1.08vw, 21px);
  }

  /* Positioned so a look that draws a shadow under it (Critters) sizes it to
     the link, not the pane. */
  .story .onward {
    position: relative;
    color: var(--look);
  }

  /* ── The plate ── */

  /*
    The figure is the section's picture. It runs out of its column to the
    right rail and the section's bottom edge, under the line layer and the
    story. The safe rect is where the old frame was:
    what has to be read stays inside it, and only picture runs past it.
  */
  .plate {
    --bleed-t: 1.6vw;
    --bleed-r: calc(var(--pad-r) - var(--rail));
    --bleed-b: var(--pad-b);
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
    color: #8d8b87;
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
    background: #000;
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

  .frame:has(.looks)::before {
    display: none;
  }

  /* Registration ticks at the corners of the safe rect. */
  .frame::before {
    content: '';
    position: absolute;
    z-index: 2;
    inset: calc(var(--safe-t) + 8px) calc(var(--safe-r) + 8px) calc(var(--safe-b) + 8px) calc(var(--safe-l) + 8px);
    pointer-events: none;
    background:
      linear-gradient(var(--look), var(--look)) 0 0 / 12px 1px no-repeat,
      linear-gradient(var(--look), var(--look)) 0 0 / 1px 12px no-repeat,
      linear-gradient(var(--look), var(--look)) 100% 0 / 12px 1px no-repeat,
      linear-gradient(var(--look), var(--look)) 100% 0 / 1px 12px no-repeat,
      linear-gradient(var(--look), var(--look)) 0 100% / 12px 1px no-repeat,
      linear-gradient(var(--look), var(--look)) 0 100% / 1px 12px no-repeat;
  }

  /* The diagrams keep their drawing in the safe rect. The Canvas floor and
     the glass figure's light still reach past it. */
  .frame :global(.depth),
  .frame :global(.glass) {
    position: absolute;
    inset: var(--safe-t) var(--safe-r) var(--safe-b) var(--safe-l);
    width: auto;
    height: auto;
  }

  .frame :global(.depth) {
    overflow: visible;
  }

  /* Its wash softens into the light below instead of ending on a line. */
  .frame :global(.glass) {
    mask-image:
      linear-gradient(to right, transparent, #000 5%, #000 95%, transparent),
      linear-gradient(transparent, #000 6%, #000 90%, transparent);
    mask-composite: intersect;
  }

  /* The shader still, blown up and dimmed, as the light the glass figure
     throws past its own edges. */
  .ambient {
    position: absolute;
    inset: -10%;
    width: 120%;
    max-width: none;
    height: 120%;
    object-fit: cover;
    filter: blur(48px) saturate(0.8) brightness(0.55);
  }

  video {
    display: block;
    width: 100%;
    height: 100%;
    max-width: none;
    object-fit: cover;
  }

  /* The Ember master is brightness alone. Over a plate of the look's colour,
     the luminosity blend keeps every step of that brightness and takes its hue
     from the look, where a multiply would crush the highlights. */
  .frame:has(video.tinted) {
    background: var(--look);
  }

  video.tinted {
    mix-blend-mode: luminosity;
  }

  /* ── Theming ── */

  /* Runs off the section's right and bottom edges: the last column and row
     are slices of their workspaces. */
  .looks {
    position: absolute;
    inset: var(--safe-t) 0 0 var(--safe-l);
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 2px;
    margin: 0;
    padding: 0;
    background: var(--rule);
    list-style: none;
  }

  .looks li {
    position: relative;
    overflow: hidden;
    background: #000;
  }

  .looks img {
    display: block;
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: top left;
    opacity: calc(0.7 + 0.3 * var(--lit, 0));
  }

  .looks span {
    position: absolute;
    top: 0;
    left: 0;
    padding: 3px 7px;
    background: color-mix(in srgb, var(--look) calc(var(--lit, 0) * 100%), #050505);
    color: color-mix(in srgb, #050505 calc(var(--lit, 0) * 100%), #d7d5d3);
    font: 500 clamp(9px, 0.66vw, 12px) var(--font-mono);
    letter-spacing: 0.06em;
    text-transform: uppercase;
  }

  /* The look this page is wearing, lit. */
  :global(html[data-look='default']) li[data-look-id='default'],
  :global(html[data-look='foobar']) li[data-look-id='foobar'],
  :global(html[data-look='catrox']) li[data-look-id='catrox'],
  :global(html[data-look='llama']) li[data-look-id='llama'],
  :global(html[data-look='metro']) li[data-look-id='metro'],
  :global(html[data-look='phosphor']) li[data-look-id='phosphor'],
  :global(html[data-look='critters']) li[data-look-id='critters'],
  :global(html[data-look='diffuse']) li[data-look-id='diffuse'],
  :global(html[data-look='evergreen']) li[data-look-id='evergreen'] {
    --lit: 1;

    outline: 2px solid var(--look);
    outline-offset: -2px;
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
    .plate[data-kind='diagram'] {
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
