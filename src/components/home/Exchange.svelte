<script lang="ts">
  import Rich from '$components/Rich.svelte'
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'
  import { ArrowUpRight } from '@lucide/svelte'

  const { t, href } = i18n()

  // The four files rox makes and takes. Each jacket links to the nearest thing
  // a reader can do with one.
  const PACKAGES = [
    { kind: 'workspace', ext: '.roxw', key: 'home-exchange-workspace', href: `${href('/')}#looks`, outbound: false },
    { kind: 'object', ext: '.roxo', key: 'home-exchange-object', href: href('/music-visualizer'), outbound: false },
    { kind: 'plugin', ext: '.roxp', key: 'home-exchange-plugin', href: `${SITE.repo}/tree/main/examples/plugins/internet-archive`, outbound: true },
    { kind: 'renderer', ext: '.roxr', key: 'home-exchange-renderer', href: SITE.rendererGuide, outbound: true },
  ]

  // Lines per jacket drawing.
  const STROKES = Array.from({ length: 23 }, (_, n) => n)
</script>

<section id="exchange">
  <div class="lead">
    <h2><Rich key="home-exchange" /></h2>
    <p>{t('home-exchange.body')}</p>
  </div>

  <div class="collection">
    {#each PACKAGES as item (item.kind)}
      <a class="plain" href={item.href} rel={item.outbound ? 'noreferrer' : undefined} data-kind={item.kind}>
        <div class="package" aria-hidden="true">
          <div class="record"></div>
          <div class="jacket">
            <span>{item.ext}</span>
            <svg viewBox="0 0 240 240">
              {#each STROKES as n (n)}
                <g>
                  {#if item.kind === 'workspace'}
                    <rect x={25 + n * 3} y={12 + n * 4} width={192 - n * 4} height={196 - n * 3} transform="rotate({-12 + n * 1.8},120,120)" />
                  {:else if item.kind === 'object'}
                    <ellipse cx="120" cy="120" rx="48" ry="115" transform="rotate({(n * 7.83).toFixed(2)},120,120)" />
                  {:else if item.kind === 'plugin'}
                    <path d="M{-12 + n * 12} -5 C{300 - n * 11} 65 {-50 + n * 10} 175 {250 - n * 12} 245" />
                  {:else}
                    <ellipse cx={(110 + Math.sin(n / 4) * 45).toFixed(1)} cy={26 + n * 8.5} rx={(38 + n * 2.2).toFixed(1)} ry={(16 + n * 1.2).toFixed(1)} transform="rotate(-21,120,120)" />
                  {/if}
                </g>
              {/each}
            </svg>
          </div>
        </div>
        <h3>{t(item.key)}</h3>
        <p>{t(`${item.key}.body`)}</p>
        <span class="link">{t(`${item.key}.link`)} <ArrowUpRight size={16} aria-hidden="true" /></span>
      </a>
    {/each}
  </div>

  <a class="browse plain" href={SITE.addons} rel="noreferrer">
    {t('home-exchange-browse')}
    <ArrowUpRight size={28} aria-hidden="true" />
  </a>
</section>

<style>
  section {
    /* Two jacket stocks, alternating down the row. */
    --jacket: #151515;
    --jacket-ink: var(--look);
    --jacket-alt: #f5f2e8;
    --jacket-alt-ink: #161616;

    --ease-jacket: cubic-bezier(0.45, 0, 0.2, 1);

    overflow: hidden;
    padding: calc(clamp(58px, 7vw, 160px) + var(--blend, 0px)) var(--edge) calc(2 * var(--blend, 0px));
    background: var(--flood);
    color: var(--on-flood);
  }

  /* Critters by day floods in black, so its dark jackets need an edge. */
  :global(.light[data-look='critters']) section {
    --jacket: #2e2e2e;
    --jacket-ink: #f2f1ec;
  }

  .lead {
    display: flex;
    align-items: end;
    justify-content: space-between;
    gap: 24px;
  }

  h2 {
    color: inherit;
    font: 720 min(5.5vw, 128px) / 1.03 var(--font-display);
    font-variation-settings: 'wdth' 82;
    letter-spacing: -0.055em;
    margin-left: -0.04em;
  }

  h2 :global(em) {
    display: inline-block;
    font-style: normal;
    transform: skew(-12deg);
  }

  .lead p {
    max-width: 37%;
    font-size: clamp(15px, 1.17vw, 23px);
  }

  .collection {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 3vw;
    margin: 8vw 0 5vw;
  }

  .collection a {
    display: flex;
    flex-direction: column;
    min-width: 0;
    color: inherit;
  }

  /* ── Jackets ── */

  .package {
    position: relative;
    aspect-ratio: 1;
    margin-right: 8%;
  }

  .record {
    position: absolute;
    top: 2%;
    left: 2%;
    width: 96%;
    height: 96%;
    border-radius: 50%;
    background:
      radial-gradient(circle, #111 3%, var(--look) 3.5% 28%, transparent 28.5%),
      repeating-radial-gradient(circle, transparent 0 2px, #fff1 2px 3px),
      conic-gradient(#141414, #505050, #111, #141414, #383838, #111, #141414);
    transform: translateY(-10%);
  }

  .jacket {
    position: absolute;
    inset: 0;
    overflow: hidden;
    background: var(--jacket);
    box-shadow: 0 10px 15px #0002;
    color: var(--jacket-ink);
  }

  .collection a:nth-child(even) .jacket {
    background: var(--jacket-alt);
    color: var(--jacket-alt-ink);
  }

  .jacket span {
    position: absolute;
    bottom: 4%;
    left: 3%;
    z-index: 1;
    writing-mode: vertical-rl;
    transform: rotate(180deg);
    font: 740 min(3.25vw, 78px) / 1 var(--font-display);
    letter-spacing: -0.07em;
  }

  .jacket svg {
    position: absolute;
    top: 3%;
    left: 23%;
    width: 92%;
    max-width: none;
    fill: none;
    stroke: currentcolor;
    stroke-width: 2.2;
  }

  [data-kind='object'] svg {
    stroke-width: 3.8;
  }

  [data-kind='plugin'] svg {
    stroke-width: 6;
  }

  /* Each format has its own disc lift and tilt. */
  [data-kind='workspace'] {
    --tilt: -5deg;
    --lift: translate(-5%, -25%) rotate(-35deg);
  }

  [data-kind='object'] {
    --tilt: 5deg;
    --lift: translate(12%, -22%) rotate(145deg);
  }

  [data-kind='plugin'] {
    --tilt: -2deg;
    --lift: translate(1%, -29%) rotate(24deg);
  }

  [data-kind='renderer'] {
    --tilt: 3deg;
    --lift: translate(-10%, -24%) rotate(-125deg);
  }

  .jacket g {
    transform-origin: 120px 120px;
  }

  /* The sleeve tips and the disc slides out on a curve that starts and ends
     at rest, so a quick in and out turns back without a kick. The strokes'
     sway is src/home/jackets.ts. Touch screens get no hover pose: the tap
     follows the link anyway, and a sticky :hover would leave it tipped. */
  @media (prefers-reduced-motion: no-preference) {
    .package {
      transition: transform 0.7s var(--ease-jacket);
    }

    .record {
      transition: transform 0.85s var(--ease-jacket);
    }

    .collection a:focus-visible .record {
      transform: var(--lift);
    }

    .collection a:focus-visible .package {
      transform: rotate(var(--tilt));
    }

    @media (hover: hover) {
      .collection a:hover .record {
        transform: var(--lift);
      }

      .collection a:hover .package {
        transform: rotate(var(--tilt));
      }
    }

    @supports (animation-timeline: view()) {
      .jacket svg {
        animation: unfold linear both;
        animation-timeline: view();
        animation-range: entry 5% entry 100%;
      }

      @keyframes unfold {
        from {
          transform: rotate(calc(var(--tilt) * 6)) scale(0.7);
        }

        to {
          transform: rotate(0) scale(1);
        }
      }
    }
  }

  /* ── Copy under each jacket ── */

  h3 {
    margin: 1.2em 0 0.45em;
    color: inherit;
    font: 710 clamp(19px, 1.85vw, 42px) / 1.1 var(--font-display);
    letter-spacing: -0.045em;
  }

  .collection p {
    margin-bottom: 1.35em;
    font-size: clamp(15px, 1.13vw, 23px);
  }

  .link,
  .browse {
    display: flex;
    align-items: center;
    gap: 6px;
    font-weight: 630;
  }

  .link {
    margin-top: auto;
    font-size: clamp(14px, 1.05vw, 20px);
    text-decoration: underline transparent;
    text-underline-offset: 4px;
    transition: text-decoration-color 0.3s ease;
  }

  a:is(:hover, :focus-visible) .link {
    text-decoration-color: currentcolor;
  }

  /* The next seam's number rises half its height into this section. The box
     stops short of it, or its hover fill would cover the digits' top half. */
  .browse {
    justify-content: space-between;
    margin-bottom: calc(clamp(20px, 2.85vw, 58px) + 10px);
    padding: 1em 0;
    border-top: 2px solid;
    color: inherit;
    font-size: clamp(21px, 2.25vw, 40px);
    transition:
      padding 0.35s var(--ease-jacket),
      background-color 0.35s ease,
      color 0.35s ease;
  }

  .browse:is(:hover, :focus-visible) {
    padding-inline: 0.7em;
    background: var(--on-flood);
    color: var(--flood);
  }

  @media (max-width: 850px) {
    .lead {
      display: block;
    }

    h2 {
      font-size: 8vw;
    }

    .lead p {
      max-width: 47ch;
      margin-top: 18px;
    }

    .collection {
      grid-template-columns: 1fr 1fr;
      gap: 13vw 5vw;
      margin-block: 16vw 10vw;
    }

    .jacket span {
      font-size: 6.3vw;
    }

    h3 {
      font-size: clamp(15px, 4.25vw, 28px);
    }

    .collection p {
      font-size: 14px;
    }

    .link {
      font-size: 13px;
    }
  }
</style>
