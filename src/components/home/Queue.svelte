<script lang="ts">
  import { base } from '$app/paths'
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight } from '@lucide/svelte'

  const { t, href } = i18n()

  // Sixteen made-up sleeves, as static/home/covers/<n>.jpg. The originals are
  // generated art, kept outside the repo.
  // They are scenery beside the copy and stand for no queue the page describes.
  const RACKS = [0, 8].map(offset => Array.from({ length: 8 }, (_, i) => offset + i))

  // Where the section sends you next, each shown with the address it opens.
  const ROUTES = [
    { label: t('page-stream'), href: href('/stream'), shown: href('/stream'), outbound: false },
    { label: t('home-queue-plugins'), href: href('/plugins'), shown: href('/plugins'), outbound: false },
    { label: t('home-queue-addons'), href: SITE.addons, shown: new URL(SITE.addons).host, outbound: true },
  ]
</script>

<section id="sources" class="reveal">
  {#each RACKS as rack, side (side)}
    <div class="rack" class:right={side === 1} aria-hidden="true">
      {#each rack as sleeve (sleeve)}
        <img src="{base}/home/covers/{sleeve}.jpg" alt="" loading="lazy" decoding="async" width="480" height="480" />
      {/each}
    </div>
  {/each}

  <div class="copy">
    <h2>{t('home-queue')}</h2>
    <p>{t('home-queue.body')}</p>
    <p>{t('home-queue.next')}</p>
    <ul class="routes">
      {#each ROUTES as route (route.href)}
        <li>
          <a class="plain" href={route.href} rel={route.outbound ? 'noreferrer' : undefined}>
            <span class="where">{route.shown}</span>
            <span class="what">{route.label}</span>
            <ArrowUpRight size={22} aria-hidden="true" />
          </a>
        </li>
      {/each}
    </ul>
  </div>
</section>

<style>
  section {
    --cover: clamp(114px, 12.4vw, 225px);

    position: relative;
    overflow: hidden;
    padding: clamp(78px, 8vw, 170px) 0;
    background: var(--flood);
    color: var(--on-flood);
  }

  .copy {
    position: relative;
    width: min(44vw, 800px);
    margin: auto;
    text-align: center;
  }

  h2 {
    color: inherit;
    font: 720 min(4.4vw, 90px) / 1.03 var(--font-display);
    font-variation-settings: 'wdth' 82;
    letter-spacing: -0.055em;
  }

  p {
    max-width: 46ch;
    margin: 1.1em auto;
    font-size: clamp(17px, 1.25vw, 23px);
  }

  /* Three doors along a rule at the foot of the copy. */
  .routes {
    --rule: color-mix(in srgb, currentcolor 32%, transparent);

    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    margin: 2.6em 0 0;
    padding: 0;
    border-top: 2px solid;
    list-style: none;
    text-align: left;
  }

  .routes li + li {
    border-left: 1px solid var(--rule);
  }

  .routes a {
    display: grid;
    grid-template-columns: 1fr auto;
    align-content: space-between;
    gap: 22px 10px;
    height: 100%;
    padding: 14px 16px 18px;
    color: inherit;
    transition:
      background-color 0.25s ease,
      color 0.25s ease;
  }

  .routes a:is(:hover, :focus-visible) {
    background: var(--on-flood);
    color: var(--flood);
  }

  .where {
    grid-column: 1 / -1;
    overflow: hidden;
    font: 400 12px / 1.3 var(--font-mono);
    opacity: 0.75;
    text-overflow: ellipsis;
    white-space: nowrap;
  }

  .what {
    font-size: clamp(16px, 1.08vw, 20px);
    font-weight: 650;
    line-height: 1.2;
  }

  .routes a :global(svg) {
    align-self: end;
    transition: transform 0.25s ease;
  }

  .routes a:is(:hover, :focus-visible) :global(svg) {
    transform: translate(3px, -3px);
  }

  .rack {
    position: absolute;
    top: 50%;
    right: 77%;
    display: grid;
    grid-template-columns: repeat(2, var(--cover));
    gap: 12px;
    transform: translateY(-52%) rotate(-14deg);
  }

  .rack.right {
    right: auto;
    left: 77%;
    transform: translateY(-48%) rotate(-14deg);
  }

  .rack img {
    width: 100%;
    height: auto;
    aspect-ratio: 1;
    box-shadow: 0 12px 25px #0004;
    transition: transform 0.3s ease;
  }

  .rack img:hover {
    z-index: 1;
    transform: translateY(-6%) rotate(6deg) scale(1.08);
  }

  @media (max-width: 950px) {
    .copy {
      width: 51vw;
    }

    h2 {
      font-size: min(9vw, 60px);
    }

    .rack {
      right: 82%;
    }

    .rack.right {
      left: 82%;
    }
  }

  @media (max-width: 1100px) {
    .routes {
      grid-template-columns: 100%;
    }

    .routes li + li {
      border-top: 1px solid var(--rule);
      border-left: 0;
    }

    .routes a {
      gap: 4px 10px;
      padding-block: 12px 14px;
    }
  }

  @media (max-width: 740px) {
    section {
      display: flex;
      flex-direction: column;
      padding: 58px var(--edge) 0;
    }

    .copy {
      width: 100%;
    }

    .rack {
      display: none;
    }

    /* One rack, laid flat along the foot of the section. */
    .rack.right {
      position: relative;
      top: auto;
      left: 0;
      display: grid;
      grid-template-columns: repeat(8, var(--cover));
      gap: 6px;
      order: 1;
      align-self: center;
      margin: 52px 0 -8px;
      transform: rotate(-7deg);
    }
  }
</style>
