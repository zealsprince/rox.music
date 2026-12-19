<script lang="ts">
  import type { Rect } from '$lib/docks'
  import type { Release } from '$types/release'
  import { base } from '$app/paths'
  import PlatformIcon from '$components/PlatformIcon.svelte'
  import { oneClickAssets, PLATFORM_BY_ID, PLATFORMS } from '$data/platforms'
  import manifest from '$data/screenshots.generated.json'
  import { WORKSPACES } from '$data/workspaces'
  import { HEIGHT, STILL, TALL_HEIGHT, WIDTH } from '$lib/docks'
  import { i18n } from '$lib/i18n/context'
  import { ArrowDownToLine, PanelsTopLeft, RotateCcw } from '@lucide/svelte'

  const { release }: { release: Release } = $props()

  const { t, href } = i18n()

  // enhance.js has no locale, so it gets the whole sentence with a slot for the
  // platform name.
  const detected = t('download-cta-detected', { platform: '%s' })

  const shots = `${base}/screenshots/`

  // The workspaces whose capture also exists at twice the size.
  const sharp = WORKSPACES
    .filter(look => (manifest as Record<string, { widths: number[] }>)[look.id]?.widths.includes(WIDTH * 2))
    .map(look => look.id)
    .join(' ')

  // home.js swaps the capture with the workspace and needs each one's alt text.
  const alts = Object.fromEntries(WORKSPACES.map(look => [look.id, t(`${look.key}.alt`)]))

  // Runs as the parser passes the image, so the first request is already for
  // the stored workspace and theme. A default `src` would be fetched and thrown
  // away for anyone who had picked another. `<\/script>` keeps Svelte's
  // compiler from ending this script section.
  // A frame drawn wider than the capture in device pixels gets the capture at
  // twice the size, where the workspace has one. `url` in src/home.ts makes
  // the same choice, and a different answer there costs a second download.
  // The split variant asks for the tall capture first and falls back to the
  // wide one, which its frame crops. tallUrl in src/home/hero.ts picks the
  // same file, so keep the two in step.
  const pick = `<script>(function(){var r=document.documentElement,i=document.currentScript.previousElementSibling,`
    + `l=r.dataset.look||'default',n=l+'-'+(r.classList.contains('light')?'light':'dark'),`
    + `w=i.dataset.shots+n+'-'+(i.clientWidth*devicePixelRatio>${WIDTH}&&(' '+i.dataset.sharp+' ').indexOf(' '+l+' ')>=0?${WIDTH * 2}:${WIDTH})+'.webp';`
    + `if(r.dataset.hero!=='split'){i.src=w;return}`
    + `i.onerror=function(){i.onerror=null;i.src=w};`
    + `i.src=i.dataset.shots+'tall/'+n+'-'+(devicePixelRatio>1||innerWidth>1800?2832:1416)+'.webp'})()<\/script>`

  // ── Hero variants ──

  // Five compositions under review, picked with
  // ?hero=split|center|layer|stack|wild. Without the parameter the page is the
  // centred poster composition. Runs ahead of the section so its CSS applies
  // from the first paint.
  const variant = `<script>(function(){var m=/[?&]hero=(split|center|layer|stack|wild)(&|$)/.exec(location.search);`
    + `if(m)document.documentElement.dataset.hero=m[1]})()<\/script>`

  // ── Players that stay whole ──

  // Crops the capture to the part STILL names, for the workspaces whose
  // player never comes apart. The image is taken out of the flow so the
  // frame keeps its own size, then scaled and moved in percentages, so one
  // rule holds at every size and for both capture sizes. Only the scripted
  // image: the noscript copy is always Default's.
  function cropRule(scope: string, part: Rect, tall: number): string {
    const width = WIDTH / part.w * 100
    const x = -part.x / WIDTH * 100
    const y = -part.y / tall * 100

    return `${scope} #top .stage>img[data-stage-shot]{position:absolute;top:0;left:0;width:${width}%;`
      + `max-width:none;height:auto;translate:${x}% ${y}%}`
  }

  // The controls go too, so there's nothing to tab to.
  function stillRules(look: string, wide: Rect, tall: Rect): string {
    const scope = `html[data-look='${look}']`

    return [
      `${scope} #top .stage{overflow:clip}`,
      `${scope} #top .editors button{display:none}`,
      cropRule(scope, wide, HEIGHT),
      cropRule(`html[data-hero='split']${scope.slice(4)}`, tall, TALL_HEIGHT),
    ].join('')
  }

  // The tag name is spliced in: a literal style tag in here ends the script
  // section for svelte-check, even though the compiler takes it.
  const tag = 'style'
  const still = `<${tag}>${Object.entries(STILL).map(([look, { wide, tall }]) => stillRules(look, wide, tall)).join('')}</${tag}>`

  // ── Headline per workspace ──

  /** A run of headline text, and whether it's the coloured phrase. */
  type Segment = [text: string, em: 0 | 1]

  // Underscores mark the coloured phrase. In Japanese it comes first.
  function segments(text: string): Segment[] {
    return text.split('_')
      .map((part, i): Segment => [part, (i % 2) as 0 | 1])
      .filter(([part]) => part)
  }

  // Written out key by key so the locale checker can see them.
  const heads: Record<string, { head: Segment[], lede: string }> = {
    default: { head: segments(t('home-hero')), lede: t('home-hero.lede') },
    foobar: { head: segments(t('home-hero-foobar')), lede: t('home-hero-foobar.lede') },
    catrox: { head: segments(t('home-hero-catrox')), lede: t('home-hero-catrox.lede') },
    llama: { head: segments(t('home-hero-llama')), lede: t('home-hero-llama.lede') },
    metro: { head: segments(t('home-hero-metro')), lede: t('home-hero-metro.lede') },
    phosphor: { head: segments(t('home-hero-phosphor')), lede: t('home-hero-phosphor.lede') },
    critters: { head: segments(t('home-hero-critters')), lede: t('home-hero-critters.lede') },
    diffuse: { head: segments(t('home-hero-diffuse')), lede: t('home-hero-diffuse.lede') },
    evergreen: { head: segments(t('home-hero-evergreen')), lede: t('home-hero-evergreen.lede') },
  }

  const lead = heads.default.head.slice(0, -1)
  const end = heads.default.head.at(-1)!

  // Same idea as `pick`: each runs as the parser passes its element, so a
  // stored workspace's words are the first ones painted. The headline's half
  // is fillHead and fitHead from src/home/headline.ts, minified by hand, which
  // takes over for later changes. Keep the two in step.
  const swapHead = `<script>(function(){var h=document.currentScript.previousElementSibling,o=h.parentElement,`
    + `v=JSON.parse(h.dataset.heads)[document.documentElement.dataset.look];`
    + `function f(el,a){el.textContent='';a.forEach(function(s){var e=document.createElement('em');`
    + `e.textContent=s[0];el.append(s[1]?e:s[0])})}`
    + `if(v){f(h.children[0],v.head.slice(0,-1));f(h.children[1],v.head.slice(-1));f(h.children[2],v.head.slice(0,-1))}`
    + `var r=document.createRange();r.selectNodeContents(h.children[1]);`
    + `var w=r.getBoundingClientRect().width/(parseFloat(o.style.getPropertyValue('--shrink'))||1),`
    + `m=parseFloat(getComputedStyle(o).getPropertyValue('--room'))*h.getBoundingClientRect().width;`
    + `if(w)o.style.setProperty('--shrink',String(Math.min(1,Math.floor(m/w*1000)/1000)))})()<\/script>`

  const swapLede = `<script>(function(){var p=document.currentScript.previousElementSibling,`
    + `v=JSON.parse(document.querySelector('[data-heads]').dataset.heads)[document.documentElement.dataset.look];`
    + `if(v)p.textContent=v.lede})()<\/script>`
</script>

<!-- eslint-disable-next-line svelte/no-at-html-tags -->
{@html variant}
<!-- eslint-disable-next-line svelte/no-at-html-tags -->
{@html still}

<section class="opening" id="top">
  <div class="art" aria-hidden="true" data-ridges></div>

  <!-- The two parts of the poster title size independently. The third span
       repeats the first in outline only in the layered variant. -->
  <h1 data-heads={JSON.stringify(heads)}>
    <span class="lead-in">{#each lead as [text, em], i (i)}{#if em}<em>{text}</em>{:else}{text}{/if}{/each}</span>
    <span class="end">{#if end[1]}<em>{end[0]}</em>{:else}{end[0]}{/if}</span>
    <span class="ghost" aria-hidden="true">{#each lead as [text, em], i (i)}{#if em}<em>{text}</em>{:else}{text}{/if}{/each}</span>
  </h1>
  <!-- eslint-disable-next-line svelte/no-at-html-tags -->
  {@html swapHead}

  <div class="pitch">
    <p data-lede>{t('home-hero.lede')}</p>
    <!-- eslint-disable-next-line svelte/no-at-html-tags -->
    {@html swapLede}

    <!--
      Goes to the download page until enhance.js knows the OS. Then it becomes
      that platform's file, read from the hidden anchors below.
    -->
    <div class="actions">
      <a class="cta plain" href={href('/download')} data-download-primary data-download-template={detected}>
        <ArrowDownToLine size={21} strokeWidth={2.4} aria-hidden="true" />
        <span data-download-label>{t('download-cta')}</span>
      </a>
      <!-- The button above guesses one file from the OS. A Linux reader may
           want the AppImage, the AUR or the flake instead. -->
      <a class="all plain" href={href('/download')}>{t('download-all')}</a>
    </div>
    {#each oneClickAssets(release) as asset (asset.platform)}
      <a hidden href={asset.url} data-download-asset={asset.platform} data-platform-label={PLATFORM_BY_ID[asset.platform].label}>
        {PLATFORM_BY_ID[asset.platform].label}
      </a>
    {/each}

    <div class="platforms">
      {#each PLATFORMS as platform (platform.id)}
        <a class="plain" href={href(`/${platform.id}`)}>
          <PlatformIcon platform={platform.id} size={16} />
          {platform.label}
        </a>
      {/each}
    </div>
  </div>

  <div class="showcase" id="looks">
    <!--
      home.js cuts the capture into its panels on canvases, spreads them on
      hover and trades their places. An illustration of a workspace coming
      apart, with none of the app's own editing behind it.
    -->
    <div
      class="stage"
      role="group"
      aria-label={t('home-stage')}
      data-stage
      data-swap-x={t('home-stage-swap.x')}
      data-swap-y={t('home-stage-swap.y')}
      data-alts={JSON.stringify(alts)}
    >
      <img
        class="shot"
        alt={alts.default}
        width={WIDTH}
        height={HEIGHT}
        fetchpriority="high"
        data-stage-shot
        data-shots={shots}
        data-sharp={sharp}
      />
      <!-- eslint-disable-next-line svelte/no-at-html-tags -->
      {@html pick}
      <noscript>
        <img class="shot" src="{shots}default-dark-{WIDTH}.webp" alt={alts.default} width={WIDTH} height={HEIGHT} />
      </noscript>
      <div class="parts" data-stage-parts hidden></div>
    </div>

    <div class="editors">
      <button class="reset" type="button" aria-label={t('home-stage-reset')} title={t('home-stage-reset')} data-stage-reset hidden>
        <RotateCcw size={16} aria-hidden="true" />
      </button>
      <button class="edit" type="button" aria-pressed="false" data-stage-edit data-done={t('home-stage-edit.done')}>
        <PanelsTopLeft size={16} aria-hidden="true" />
        <span>{t('home-stage-edit')}</span>
      </button>
    </div>
  </div>
</section>

<style>
  .opening {
    position: relative;
    isolation: isolate;
    /* The headline's size, shared with the player, which tucks in beside the
       headline's last line. home.js sets --shrink when a workspace's last
       line would otherwise take more than --room of the width. */
    --head: calc(min(5.3vw, 108px) * var(--fit, 1));
    --type: calc(var(--head) * var(--shrink, 1));
    --room: 0.48;

    /* The headline's lead-in runs across the top. Its last line takes the
       first column, which widens for a long one up to where the player keeps
       half the width, and the player starts level with it. */
    display: grid;
    grid-template-columns: minmax(39.2%, max-content) minmax(50%, 1fr);
    grid-template-rows: auto auto 1fr;
    align-items: start;
    column-gap: 2%;
    overflow: clip;
    /* The artwork runs up underneath the header. */
    margin-top: calc(-1 * var(--mast) - 1px);
    padding: calc(var(--mast) + clamp(68px, 6.4vw, 142px)) var(--edge) clamp(100px, 9.8vw, 230px);
    background: var(--bg-plate);
    color: var(--text-bright);
  }

  /* ── Artwork ── */

  .art,
  .art::before,
  .art::after {
    content: '';
    position: absolute;
    inset: 0;
    pointer-events: none;
  }

  .art {
    --mountains: url('/home/ridges.webp');
    --glow: #ff920061;

    z-index: -1;
  }

  :global(html.light) .art {
    --mountains: url('/home/ridges-light.webp');
    --glow: #ffb30044;
  }

  /* home.js draws the ridges on a canvas in the look's own colours. The class
     is set before first paint, so the image never shows or loads with it. */
  :global(html.js) .art {
    --mountains: none;
  }

  .art :global(canvas) {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
  }

  /* Critters draws in its near-white or near-black, which would outshout the
     headline at full strength. */
  :global([data-look='critters']) .art :global(canvas) {
    opacity: 0.55;
  }

  :global([data-look='diffuse']) .art :global(canvas) {
    opacity: 0.2;
  }

  /* Without the script the ridges are this image, drawn in amber. The look
     turns them to its own colour. */
  .art::before {
    background:
      radial-gradient(ellipse 38% 20% at 16% 77%, var(--bg-root), transparent),
      radial-gradient(ellipse 53% 60% at 82% 54%, var(--glow), transparent),
      var(--mountains) center bottom / 100% 100% no-repeat;
    filter: hue-rotate(var(--hue)) saturate(var(--sat));
    transition:
      filter 0.45s ease,
      opacity 0.35s ease;
  }

  .art::after {
    background: var(--texture);
    mask-image: linear-gradient(115deg, transparent 25%, black 80%);
  }

  :global([data-look='default']) .art::after {
    background: radial-gradient(ellipse 41% 48% at 72% 56%, #ffb3006e, #ff7a001a 70%, transparent);
  }

  :global([data-look='critters']) .art::after {
    opacity: 0.38;
  }

  :global([data-look='diffuse']) .art::before {
    opacity: 0.08;
  }

  /* ── Pitch ── */

  /* Sized out of the first column's width, so only the headline's last line
     decides how wide that column gets. */
  .pitch {
    grid-column: 1;
    grid-row: 3;
    contain: inline-size;
  }

  /* One heading whose two spans sit in the section's own tracks. A subgrid
     keeps the h1's box, which display: contents would drop for some
     screen readers. */
  h1 {
    display: grid;
    grid-template-columns: subgrid;
    grid-template-rows: subgrid;
    grid-column: 1 / -1;
    grid-row: 1 / 3;
    color: inherit;
    font: 750 var(--type) / 0.99 var(--font-display);
    font-variation-settings: 'wdth' 80;
    letter-spacing: -0.06em;
    text-wrap: wrap;
  }

  /* app.scss gives everything a 0.01ms transition under reduced motion, so a
     new --shrink would land a frame late and a second fit in that frame
     would measure the old size. */
  h1,
  h1 :global(*) {
    transition-property: none;
  }

  .lead-in,
  .end {
    margin-left: -0.045em;
  }

  .lead-in {
    grid-area: 1 / 1 / 2 / -1;
  }

  /* One line, always. A long one shrinks the type rather than wrapping. */
  .end {
    grid-area: 2 / 1;
    white-space: nowrap;
  }

  .ghost {
    display: none;
  }

  /* Measured in Chromium against the old fixed columns: the scale at which
     each language's default last line fits 40 percent of the width. Without
     it the first column widens and the player gives up the difference. */
  .opening:global(:lang(fr)) {
    --fit: 0.95;
  }

  .opening:global(:lang(ru)) {
    --fit: 0.92;
  }

  .opening:global(:lang(ja)) {
    --fit: 0.88;
  }

  .opening:global(:lang(it)) {
    --fit: 0.87;
  }

  .opening:global(:lang(de)) {
    --fit: 0.83;
  }

  /* No spaces to break at, so the line turns between the two phrases. */
  :global(:lang(ja)) h1,
  :global(:lang(zh)) h1 {
    word-break: keep-all;
  }

  /* A line of its own, in every language. */
  h1 :global(em) {
    display: block;
    width: fit-content;
    white-space: nowrap;
    color: var(--accent-text);
    font-style: normal;
    font-variation-settings: 'wdth' 108;
    transform: skewX(-10deg);
  }

  /* Phosphor is a terminal. Its emphasis is the mono face, upright. */
  :global([data-look='phosphor']) h1 :global(em) {
    font-family: var(--font-mono);
    font-size: 0.89em;
    transform: none;
  }

  .pitch p {
    max-width: min(90%, 39ch);
    margin-block: clamp(22px, 2vw, 40px) clamp(26px, 2.4vw, 46px);
    color: var(--text);
    font-size: clamp(17px, 1.3vw, 25px);
    line-height: 1.52;
  }

  .actions {
    display: flex;
    flex-wrap: wrap;
    gap: 10px;
  }

  /* Matches the primary button's box, so the two sit as a pair. */
  .all {
    display: flex;
    align-items: center;
    padding: 0.83em 1.3em;
    border-radius: 5px;
    box-shadow: inset 0 0 0 1px var(--border-light);
    color: inherit;
    font: 560 clamp(17px, 1.28vw, 23px) / 1.25 var(--font-sans);
    letter-spacing: -0.025em;
  }

  .all:hover {
    box-shadow: inset 0 0 0 1px currentcolor;
    color: var(--accent-text);
  }

  .platforms {
    display: flex;
    flex-wrap: wrap;
    gap: 0.4em 1.3em;
    margin-top: 18px;
    font-size: clamp(13px, 1vw, 17px);
  }

  .platforms a {
    display: flex;
    align-items: center;
    gap: 0.42em;
    color: var(--text);
  }

  .platforms a:hover {
    color: var(--accent-text);
  }

  /* ── Player ── */

  /* Starts on the headline's last line, a little below the top of its line
     box, where the letters begin. */
  .showcase {
    grid-column: 2;
    grid-row: 2 / 4;
    min-width: 0;
    margin-top: calc(0.19 * var(--type));
  }

  @supports not (grid-template-rows: subgrid) {
    h1 {
      display: block;
    }

    .showcase {
      grid-row: 3;
      margin-top: 0;
    }
  }

  .stage {
    position: relative;
    aspect-ratio: 1416 / 876;
    filter: drop-shadow(0 14px 22px #0003);
  }

  .shot {
    display: block;
    width: 100%;
    height: auto;
  }

  .stage:global(.cut) .shot {
    opacity: 0;
  }

  /* The scripted image has no src until the inline script runs. Without
     scripts it would print its alt text above the noscript copy. */
  :global(html:not(.js)) .shot[data-stage-shot] {
    display: none;
  }

  .parts {
    position: absolute;
    inset: 0;
    pointer-events: none;
    container-type: inline-size;
  }

  /* Canvases and handles are made by home.js, outside Svelte's scoping. */
  .parts :global(canvas),
  .parts :global(button) {
    position: absolute;
    transition:
      left 0.34s,
      top 0.34s,
      transform 0.32s cubic-bezier(0.22, 0.8, 0.3, 1),
      filter 0.25s;
  }

  .parts:global(.editing) :global(canvas) {
    transform: translate(var(--dx), var(--dy)) scale(0.973, 0.955);
    filter: drop-shadow(0 6px 10px #0006);
  }

  .parts :global(button) {
    display: grid;
    place-items: center;
    width: clamp(30px, 6cqw, 46px);
    aspect-ratio: 1;
    padding: 0;
    border: none;
    border-radius: 50%;
    background: var(--accent);
    box-shadow: 0 2px 14px #0009;
    color: var(--text-on-accent);
    cursor: pointer;
    pointer-events: auto;
    transform: translate(-50%, -50%);
  }

  .parts :global(button[hidden]) {
    display: none;
  }

  .parts :global(button:hover) {
    background: white;
    color: #101010;
  }

  .parts :global(button:focus-visible) {
    outline-color: var(--text-bright);
  }

  .parts :global(button svg) {
    width: 18px;
    height: 18px;
  }

  .editors,
  .editors button {
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .editors {
    position: relative;
    gap: 6px;
    margin-top: clamp(18px, 2vw, 40px);
    /* Holds its height before the script shows the buttons. */
    min-height: 40px;
  }

  .editors button {
    gap: 7px;
    height: 40px;
    padding: 0 16px;
    border: 0;
    border-radius: 4px;
    background: var(--bg-raised);
    color: inherit;
    font: 520 14px var(--font-sans);
    cursor: pointer;
  }

  .editors button[hidden],
  :global(html:not(.js)) .editors button {
    display: none;
  }

  .editors button:hover,
  .edit:global([aria-pressed='true']) {
    color: var(--accent-text);
  }

  @media (max-width: 1150px) {
    .opening {
      padding-block: calc(var(--mast) + 70px) 110px;
    }

  }

  @media (max-width: 950px) {
    .opening {
      --head: calc(min(12.6vw, 82px) * var(--fit, 1));

      --room: 1;

      grid-template-columns: 100%;
      grid-template-rows: none;
      padding-block: calc(var(--mast) + 50px) 72px;
    }

    .showcase {
      grid-column: 1;
      grid-row: 4;
      margin-top: 42px;
    }

    .pitch p {
      max-width: 46ch;
    }

    .art::before {
      background-position: 64% bottom;
      background-size:
        100% 100%,
        100% 100%,
        auto 64%;
    }
  }

  @media (max-width: 520px) {
    .opening {
      padding-block: calc(var(--mast) + 40px) 46px;
    }

    .showcase {
      margin-top: 34px;
    }

    .pitch p {
      margin-block: 18px 22px;
      font-size: 16px;
    }

    .platforms {
      margin-top: 14px;
    }

    .art::before {
      background-position: 54% bottom;
      background-size:
        100% 100%,
        100% 100%,
        auto 53%;
    }
  }

  /* ── Variant: split ── */

  /* Headline, lede and buttons as one column beside a tall player, the pair
     centred in a hero that fills the screen. The player's height is capped
     by the viewport so its bottom edge is never under the bar. */
  @media (min-width: 951px) {
    :global(html[data-hero='split']) .opening {
      --head: calc(min(5.6vw, 118px) * var(--fit, 1));
      --fit: 1;
      --room: 1;

      grid-template-columns: minmax(0, 1fr) min(58%, calc((100svh - var(--mast) - 230px) * 8 / 7));
      grid-template-rows: auto auto;
      align-content: center;
      align-items: center;
      column-gap: clamp(40px, 4.6vw, 120px);
      min-height: 100svh;
      padding-block: calc(var(--mast) + clamp(40px, 4vw, 96px)) calc(var(--bar) + clamp(32px, 3vw, 72px));
    }

    :global(html[data-hero='split']) h1 {
      display: block;
      grid-column: 1;
      grid-row: 1;
      align-self: end;
      text-wrap: balance;
    }

    :global(html[data-hero='split']) .lead-in,
    :global(html[data-hero='split']) .end {
      display: block;
    }

    /* Only the phrase takes --shrink. A long one in a narrow column would
       otherwise take the lead-in down to a caption. */
    :global(html[data-hero='split']) .lead-in {
      font-size: var(--head);
      text-wrap: pretty;
    }

    :global(html[data-hero='split']) h1 :global(em) {
      font-variation-settings: 'wdth' 92;
    }

    :global(html[data-hero='split']) .pitch {
      grid-column: 1;
      grid-row: 2;
      align-self: start;
    }

    :global(html[data-hero='split']) .showcase {
      position: relative;
      grid-column: 2;
      grid-row: 1 / 3;
      margin-top: 0;
    }
  }

  :global(html[data-hero='split']) .stage {
    aspect-ratio: 8 / 7;
  }

  /* The tall capture fills the frame exactly. Until it exists the wide one
     stands in, cropped from its left edge. */
  :global(html[data-hero='split']) .shot {
    height: 100%;
    object-fit: cover;
    object-position: 0 0;
  }

  /* No panel trading here: the cuts are measured on the wide capture. */
  :global(html[data-hero='split']) .editors {
    display: none;
  }

  /* ── Variant: center ── */

  /* The old site's order: headline, lede and buttons on the centre line, and
     the wide player running the full measure under them. */
  @media (min-width: 951px) {
    :global(html[data-hero='center']) .opening {
      --head: calc(min(5.4vw, 112px) * var(--fit, 1));
      --fit: 1;
      --room: 0.96;

      grid-template-columns: 100%;
      grid-template-rows: none;
      justify-items: center;
      padding-top: calc(var(--mast) + clamp(40px, 3.8vw, 92px));
      text-align: center;
    }

    :global(html[data-hero='center']) h1 {
      display: block;
      grid-column: 1;
      grid-row: 1;
      width: 100%;
    }

    :global(html[data-hero='center']) .lead-in,
    :global(html[data-hero='center']) .end {
      display: block;
      text-wrap: balance;
    }

    :global(html[data-hero='center']) h1 :global(em) {
      margin-inline: auto;
    }

    :global(html[data-hero='center']) .pitch {
      display: flex;
      flex-direction: column;
      align-items: center;
      grid-column: 1;
      grid-row: 2;
      contain: none;
    }

    :global(html[data-hero='center']) .pitch p {
      max-width: 66ch;
      margin-block: clamp(18px, 1.5vw, 32px) clamp(22px, 1.8vw, 36px);
    }

    :global(html[data-hero='center']) .actions,
    :global(html[data-hero='center']) .platforms {
      justify-content: center;
    }

    :global(html[data-hero='center']) .showcase {
      grid-column: 1;
      grid-row: 3;
      width: min(100%, 1640px);
      margin-top: clamp(40px, 3.4vw, 80px);
    }
  }

  /* ── Variant: layer ── */

  /* The lead-in set condensed and heavy, run behind the player, and drawn
     again as an outline over it so the words read straight through. The
     phrase is wide and lighter, offset under it and in front of everything.
     The ridges pass between the solid words and the player. Only the phrase
     takes --shrink, so a long one leaves the lead-in at full size. */
  :global(html[data-hero='layer']) .opening {
    --fit: 1;
    --room: 0.84;
  }

  :global(html[data-hero='layer']) .lead-in,
  :global(html[data-hero='layer']) .ghost {
    font-size: var(--head);
    font-weight: 900;
    font-variation-settings: 'wdth' 75;
    line-height: 0.86;
    letter-spacing: -0.035em;
  }

  /* The halo is the plate's colour, so the phrase cuts a clean edge through
     the ridges and the picture alike. */
  :global(html[data-hero='layer']) .end {
    position: relative;
    z-index: 3;
    margin-top: -0.08em;
    padding-left: 0.7em;
    -webkit-text-stroke: 0.09em var(--bg-plate);
    paint-order: stroke fill;
  }

  /* On a phone the Chinese lead-in has no break and fills the width, so it
     follows the phrase's shrink like the other variants. */
  @media (max-width: 950px) {
    :global(html[data-hero='layer']) .lead-in {
      font-size: var(--type);
      text-wrap: balance;
    }
  }

  :global(html[data-hero='layer']) .end :global(em) {
    font-weight: 640;
    font-variation-settings: 'wdth' 138;
    letter-spacing: -0.045em;
  }

  @media (min-width: 951px) {
    :global(html[data-hero='layer']) .opening {
      --head: calc(min(7.4vw, 152px) * var(--fit, 1));
      --tuck: calc(0.24 * var(--head));

      grid-template-columns: minmax(0, 38fr) minmax(0, 62fr);
      column-gap: 0;
    }

    /* Under the ridges, which sit at -1. */
    :global(html[data-hero='layer']) .lead-in {
      position: relative;
      z-index: -2;
    }

    /* Clipped to the player's box: the last --tuck of the lead-in, and from
       the second column, less the negative margin both spans share. The
       fill is nearly the plate, so the screenshot never shows through the
       letters. */
    :global(html[data-hero='layer']) .ghost {
      display: block;
      position: relative;
      z-index: 2;
      grid-area: 1 / 1 / 2 / -1;
      margin-left: -0.045em;
      color: color-mix(in srgb, var(--bg-plate) 90%, transparent);
      -webkit-text-stroke: max(1.5px, 0.012em) var(--text-bright);
      clip-path: inset(calc(100% - var(--tuck)) 0 0 calc(38% + 0.028em));
      pointer-events: none;
    }

    :global(html[data-hero='layer']) .ghost :global(em) {
      color: inherit;
      -webkit-text-stroke-color: var(--accent-text);
    }

    :global(html[data-hero='layer']) .end {
      grid-area: 2 / 1 / 3 / -1;
    }

    /* The player starts at the phrase's row, so the phrase sits on its top
       edge however many lines the lead-in wraps to. Pulled up by --tuck,
       the lead-in's last baseline and descenders go under that edge. */
    :global(html[data-hero='layer']) .showcase {
      position: relative;
      z-index: 1;
      grid-column: 2;
      grid-row: 2 / 4;
      margin-top: calc(-1 * var(--tuck));
    }

    /* A calm ground for the type that crosses the top edge, fading out
       before the panels start. Above the canvases the stage draws. */
    :global(html[data-hero='layer']) .stage::after {
      content: '';
      position: absolute;
      inset: 0 0 auto;
      z-index: 1;
      height: calc(var(--tuck) + 1.1 * var(--type));
      background: linear-gradient(var(--bg-plate) 0 35%, color-mix(in srgb, var(--bg-plate) 60%, transparent) 70%, transparent);
      pointer-events: none;
    }

    :global(html[data-hero='layer']) .pitch {
      padding-right: clamp(24px, 2.6vw, 56px);
    }

    :global(html[data-hero='layer']) .pitch p {
      max-width: none;
      font-size: clamp(17px, 1.16vw, 22px);
    }
  }

  /* ── Variant: stack ── */

  /* The headline centred and set huge over the whole measure, the lead-in
     condensed and under the ridges, the phrase wide and in front, across
     the player's top edge and out past its left side. Lede and buttons sit
     in the corner the phrase leaves, beside the player. Only the phrase
     takes --shrink. */
  :global(html[data-hero='stack']) .opening {
    --fit: 1;
  }

  :global(html[data-hero='stack']) .lead-in {
    font-weight: 900;
    font-variation-settings: 'wdth' 75;
    line-height: 0.84;
    letter-spacing: -0.035em;
    text-wrap: balance;
  }

  :global(html[data-hero='stack']) .end {
    position: relative;
    z-index: 3;
    -webkit-text-stroke: 0.09em var(--bg-plate);
    paint-order: stroke fill;
  }

  :global(html[data-hero='stack']) .end :global(em) {
    font-weight: 640;
    font-variation-settings: 'wdth' 138;
    letter-spacing: -0.045em;
  }

  @media (max-width: 950px) {
    :global(html[data-hero='stack']) .opening {
      --room: 0.86;
    }

    :global(html[data-hero='stack']) .end {
      margin-top: -0.08em;
      padding-left: 0.7em;
    }
  }

  @media (min-width: 951px) {
    :global(html[data-hero='stack']) .opening {
      --head: min(7.8vw, 160px);
      --room: 0.94;

      grid-template-columns: minmax(0, 35fr) minmax(0, 65fr);
      grid-template-rows: auto auto auto 1fr;
      column-gap: clamp(28px, 3vw, 64px);
      padding-top: calc(var(--mast) + clamp(20px, 2vw, 52px));
    }

    /* Under the ridges, which sit at -1. */
    :global(html[data-hero='stack']) .lead-in {
      position: relative;
      z-index: -2;
      margin-inline: 0;
      font-size: var(--head);
      text-align: center;
    }

    :global(html[data-hero='stack']) .lead-in :global(em),
    :global(html[data-hero='stack']) .end :global(em) {
      margin-inline: auto;
    }

    :global(html[data-hero='stack']) .end {
      grid-area: 2 / 1 / 3 / -1;
      margin: 0.02em 0 0;
      text-align: center;
    }

    /* Starts halfway down the phrase, so the phrase straddles its top edge.
       Its width is capped so it ends above the bar even when the lead-in
       takes two lines, which the CSS can't see: the sum is the header, two
       lead-in lines, the half phrase above the edge, the bar and the
       padding. */
    :global(html[data-hero='stack']) .showcase {
      position: relative;
      z-index: 1;
      grid-column: 2;
      grid-row: 3 / 5;
      justify-self: end;
      width: min(100%, calc((100svh - var(--mast) - 1.64 * var(--head) - 0.45 * var(--type) - var(--bar) - 64px) * 1416 / 876));
      margin-top: calc(-0.55 * var(--type));
    }

    :global(html[data-hero='stack']) .pitch {
      grid-column: 1;
      grid-row: 3 / 5;
    }

    :global(html[data-hero='stack']) .pitch p {
      max-width: none;
      margin-top: clamp(14px, 1.4vw, 30px);
      font-size: clamp(17px, 1.16vw, 22px);
    }
  }

  /* ── Variant: wild ── */

  /* Stack's bones with the type pushed to its ends: the lead-in hairline thin
     and wide across the whole width, under the ridges, and the phrase at the
     heaviest weight, in front and across the player's top edge. */
  :global(html[data-hero='wild']) .opening {
    --fit: 1;
  }

  :global(html[data-hero='wild']) .lead-in {
    font-weight: 120;
    font-variation-settings: 'wdth' 125;
    line-height: 0.82;
    letter-spacing: -0.05em;
    text-wrap: balance;
  }

  :global(html[data-hero='wild']) .end {
    position: relative;
    z-index: 3;
    -webkit-text-stroke: 0.09em var(--bg-plate);
    paint-order: stroke fill;
  }

  :global(html[data-hero='wild']) .end :global(em) {
    font-weight: 1000;
    font-variation-settings: 'wdth' 150;
    letter-spacing: -0.05em;
  }

  @media (max-width: 950px) {
    :global(html[data-hero='wild']) .opening {
      --room: 0.9;
    }

    /* The Chinese lead-in has no break, so on a phone it follows the
       phrase's shrink to stay inside the width. */
    :global(html[data-hero='wild']) .lead-in {
      font-size: var(--type);
    }

    :global(html[data-hero='wild']) .end {
      margin-top: -0.12em;
    }
  }

  @media (min-width: 951px) {
    :global(html[data-hero='wild']) .opening {
      --head: min(10.4vw, 214px);
      --room: 0.94;

      grid-template-columns: minmax(0, 35fr) minmax(0, 65fr);
      grid-template-rows: auto auto auto 1fr;
      column-gap: clamp(28px, 3vw, 64px);
      padding-top: calc(var(--mast) + 4px);
    }

    /* Runs out past the page's side margins, under the ridges at -1. */
    :global(html[data-hero='wild']) .lead-in {
      position: relative;
      z-index: -2;
      margin: 0 calc(1vw - var(--edge));
      font-size: var(--head);
      text-align: center;
    }

    :global(html[data-hero='wild']) .lead-in :global(em),
    :global(html[data-hero='wild']) .end :global(em) {
      margin-inline: auto;
    }

    :global(html[data-hero='wild']) .end {
      grid-area: 2 / 1 / 3 / -1;
      margin: -0.18em 0 0;
      text-align: center;
    }

    /* Starts halfway down the phrase. Capped like stack's so it ends above
       the bar with a two-line lead-in. */
    :global(html[data-hero='wild']) .showcase {
      position: relative;
      z-index: 1;
      grid-column: 2;
      grid-row: 3 / 5;
      justify-self: end;
      width: min(100%, calc((100svh - var(--mast) - 1.64 * var(--head) - 0.3 * var(--type) - var(--bar) - 64px) * 1416 / 876));
      margin-top: calc(-0.5 * var(--type));
    }

    :global(html[data-hero='wild']) .pitch {
      grid-column: 1;
      grid-row: 3 / 5;
    }

    :global(html[data-hero='wild']) .pitch p {
      max-width: none;
      margin-top: clamp(14px, 1.4vw, 30px);
      font-size: clamp(17px, 1.16vw, 22px);
    }
  }

  /* The bottom of the full-size player disappears behind the title. The
     first two rows are also the space the whole player fits into on hover.
     Neither state moves the download links or the section after this one. */
  :global(html:not([data-hero])) .opening {
    --head: min(9.6vw, 17svh, 193px);
    --room: 0.605;
    --gap-copy: clamp(18px, 1.8vw, 36px);
    --air: clamp(22px, 3.5svh, 54px);
    --settle: cubic-bezier(0.2, 0.78, 0.18, 1);

    grid-template-columns: 100%;
    grid-template-rows: minmax(min(24vw, 32svh, 560px), 1fr) auto auto;
    justify-items: center;
    min-height: min(100svh, calc(var(--mast) + 48vw + 240px), 1350px);
    padding-block: calc(var(--mast) + var(--air)) calc(var(--bar) + var(--air));
  }

  :global(html:not([data-hero])) .art {
    grid-area: 1 / 1 / 3;
    inset: calc(-1 * var(--mast) - var(--air)) calc(-1 * var(--edge)) -6%;
    justify-self: stretch;
    align-self: stretch;
    mask-image: linear-gradient(transparent, black 22% 78%, transparent);
  }

  :global(html:not([data-hero])) .art::before {
    background:
      radial-gradient(ellipse 43% 52% at 31% 57%, var(--glow), transparent),
      radial-gradient(ellipse 46% 51% at 71% 46%, var(--glow), transparent),
      var(--mountains) center / cover no-repeat;
  }

  :global(html[data-look='default']:not([data-hero])) .art::after {
    background: radial-gradient(ellipse 56% 60% at 50% 48%, #ffbd00cf, #ff9d0059 64%, transparent);
    mask-image: none;
  }

  :global(html:not([data-hero])) h1 {
    grid-area: 2 / 1;
    position: relative;
    z-index: 2;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 2.4%;
    width: 100%;
    min-height: calc(0.94 * var(--head));
    line-height: 0.94;
    transform-origin: left bottom;
    transition: transform 0.5s var(--settle), opacity 0.3s;
  }

  :global(html:not([data-hero])) .lead-in {
    max-width: 35%;
    text-align: right;
    text-wrap: balance;
    font-size: calc(0.43 * var(--head));
    font-weight: 690;
    font-variation-settings: 'wdth' 78;
    letter-spacing: -0.055em;
  }

  :global(html:not([data-hero])) .end {
    flex: none;
    font-weight: 895;
    letter-spacing: -0.055em;
  }

  :global(html:not([data-hero])) .end :global(em) {
    font-variation-settings: 'wdth' 104;
    transform: skewX(-12deg);
  }

  :global(html[data-look='phosphor']:not([data-hero])) .end :global(em) {
    transform: none;
  }

  :global(html:is([data-look='phosphor'], [data-look='critters']):not([data-hero])) h1 span {
    letter-spacing: 0;
  }

  /* Japanese emphasises the first phrase. Let that phrase turn, and
     reserve the full right column for the unbroken player name. */
  :global(html:not([data-hero])) .lead-in:lang(ja) :global(em) {
    white-space: normal;
    word-break: normal;
    max-width: 100%;
    line-height: 1.08;
  }

  @media (min-width: 951px) {
    :global(html:not([data-hero])) .lead-in:is(:lang(ru), :lang(uk), :lang(zh), :lang(ja)) {
      font-size: calc(0.355 * var(--head));
    }
  }

  /* Without the fitter the title can use as many lines as it needs. */
  :global(html:not(.js)) h1 {
    flex-wrap: wrap;
    text-align: center;
  }

  :global(html:not(.js)) .end,
  :global(html:not(.js)) .end :global(em) {
    max-width: 100%;
    white-space: normal;
  }

  :global(html:not([data-hero])) .showcase {
    position: relative;
    grid-area: 1 / 1 / 3;
    align-self: stretch;
    width: min(100%, 80vw, 1560px);
    margin: 0;
    container-type: size;
    --fitted: min(94%, (100cqh - 24px) * 1416 / 876);
  }

  :global(html:not([data-hero])) .stage {
    width: min(100%, (100cqh + var(--head) * 1.25) * 1416 / 876);
    margin: 0 auto;
    filter: drop-shadow(0 12px 30px #0004);
    transition: width 0.52s var(--settle);
  }

  :global(html:not([data-hero])) .stage:global(.active) {
    width: var(--fitted);
  }

  /* Use the original capture at rest to avoid seams at fractional sizes.
     Once the reader swaps a pair, keep their arrangement instead. */
  :global(html:not([data-hero])) .stage:global(.original:not(.active)) .shot {
    opacity: 1;
    transition: opacity 0s 0.52s;
  }

  :global(html:not([data-hero])) .stage:global(.original:not(.active)) .parts {
    visibility: hidden;
    transition: visibility 0s 0.52s;
  }

  :global(html:not([data-hero])) .parts:global(.editing) :global(canvas) {
    transform: translate(calc(var(--dx) * 0.48), calc(var(--dy) * 0.48)) scale(0.985, 0.975);
  }

  :global(html:not([data-hero])) .parts :global(button) {
    z-index: 1;
  }

  @media (prefers-reduced-motion: no-preference) {
    :global(html:not([data-hero])) .parts:global(.editing) :global(button) {
      animation: settle-handle 0.24s 0.16s var(--settle) backwards;
    }
  }

  @keyframes settle-handle {
    from {
      opacity: 0;
      transform: translate(-50%, -50%) scale(0.62);
    }
  }

  /* Anchor the blur to the type so the sharp part of the artwork survives
     changes in the length of the copy. The colour wash also works without
     backdrop-filter and keeps the downloads on solid ground. */
  :global(html:not([data-hero])) .opening::before {
    content: '';
    position: absolute;
    z-index: 1;
    grid-area: 2 / 1 / -1;
    inset: calc(-1 * var(--head)) calc(-1 * var(--edge)) calc(-1 * (var(--bar) + var(--air)));
    background: linear-gradient(
      transparent,
      color-mix(in srgb, var(--bg-plate) 72%, transparent) var(--head),
      var(--bg-plate) calc(2 * var(--head))
    );
    backdrop-filter: blur(clamp(12px, 1.55vw, 32px));
    mask-image: linear-gradient(transparent, black calc(1.1 * var(--head)));
    pointer-events: none;
    transition: opacity 0.42s var(--settle);
  }

  :global(html:not([data-hero])) .opening:has(.stage:global(.active))::before {
    opacity: 0;
  }

  :global(html:not([data-hero])) .opening:has(.stage:global(.active)) h1 {
    pointer-events: none;
  }

  :global(html:not([data-hero])) .pitch {
    position: relative;
    z-index: 2;
    grid-area: 3 / 1;
    display: grid;
    grid-template-columns: minmax(0, 1fr) minmax(0, 44%);
    align-items: center;
    gap: 12px 5%;
    width: 100%;
    margin-top: var(--gap-copy);
  }

  :global(html:not([data-hero])) .pitch p {
    grid-row: span 2;
    max-width: 66ch;
    margin: 0;
    font-size: clamp(16px, 1.18vw, 23px);
    line-height: 1.4;
    text-wrap: pretty;
  }

  :global(html:not([data-hero])) .actions {
    justify-content: end;
    align-self: end;
  }

  :global(html:not([data-hero])) .platforms {
    justify-content: end;
    align-self: start;
    margin: 0;
  }

  :global(html:not([data-hero])) .editors {
    position: absolute;
    top: 8px;
    right: 8px;
    margin: 0;
  }

  @media (min-width: 951px) {
    :global(html:not([data-hero])) .pitch p {
      transition: opacity 0.24s ease 0.16s;
    }

    :global(html:not([data-hero])) .opening:has(.stage:global(.active)) .pitch p {
      opacity: 0;
      transition-delay: 0s;
    }

    /* The smaller title settles into the space left by the paragraph. */
    :global(html:not([data-hero])) .opening:has(.stage:global(.active)) h1 {
      transform: translateY(calc(var(--gap-copy) + 0.46 * var(--head))) scale(0.44);
    }

    :global(html:not([data-hero])) .showcase:has(.stage:global(.active)) .editors {
      top: auto;
      bottom: 12px;
      right: calc(50% + var(--fitted) / 2 + 18px);
      flex-direction: column;
      max-width: calc(50vw - var(--fitted) / 2 - 26px);
    }

    :global(html:not([data-hero])) .editors button {
      max-width: 100%;
      height: auto;
      min-height: 40px;
      padding: 6px 10px;
      overflow-wrap: anywhere;
    }
  }

  @media (hover: hover) and (pointer: fine) {
    /* Stay in keyboard order on a desktop even when a mouse is attached. */
    .edit:global(:not(:focus-visible, [aria-pressed='true'])) {
      clip-path: inset(50%);
      position: absolute;
      width: 1px;
      height: 1px;
      padding: 0;
    }
  }

  @media (max-width: 950px) {
    :global(html:not([data-hero])) .opening {
      --head: min(14vw, 110px);
      --room: 0.96;
      --air: clamp(16px, 4vw, 32px);
      grid-template-rows: 44vw auto auto;
      min-height: 0;
    }

    :global(html:not([data-hero])) h1 {
      flex-direction: column;
      gap: 0.06em;
      transform-origin: center bottom;
    }

    :global(html:not([data-hero])) .lead-in {
      max-width: 100%;
      text-align: center;
      font-size: min(7.25vw, 56px);
    }

    :global(html:not([data-hero])) .showcase {
      width: 96vw;
      --fitted: min(92%, (100cqh - 54px) * 1416 / 876);
    }

    :global(html:not([data-hero])) .opening:has(.stage:global(.active)) h1 {
      transform: translateY(18px) scale(0.8);
      opacity: 0;
    }

    :global(html:not([data-hero])) .pitch {
      grid-template-columns: 100%;
      justify-items: center;
    }

    :global(html:not([data-hero])) .actions,
    :global(html:not([data-hero])) .platforms {
      justify-content: center;
    }

    :global(html:not([data-hero])) .pitch p {
      grid-row: 1;
      margin-bottom: 7px;
      text-align: center;
      text-wrap: balance;
    }

    :global(html:not([data-hero])) .showcase:has(.stage:global(.active)) .editors {
      inset: auto 0 0;
    }

    /* At rest the small edit button sits on the player. Keep its full
       accessible name and show the text again when the controls open. */
    :global(html:not([data-hero])) .editors button {
      min-width: 42px;
      padding-inline: 12px;
    }

    :global(html:not([data-hero])) .edit:global([aria-pressed='false']):not(:focus-visible) span {
      position: absolute;
      width: 1px;
      height: 1px;
      clip-path: inset(50%);
      overflow: hidden;
    }

    :global(html:not([data-hero])) .actions a {
      padding-inline: 1em;
      font-size: 16px;
    }
  }
</style>
