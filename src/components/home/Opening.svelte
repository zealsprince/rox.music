<script lang="ts">
  import type { Rect } from '$lib/docks'
  import type { Release } from '$types/release'
  import { base } from '$app/paths'
  import PlatformIcon from '$components/PlatformIcon.svelte'
  import { oneClickAssets, PLATFORM_BY_ID, PLATFORMS } from '$data/platforms'
  import manifest from '$data/screenshots.generated.json'
  import { WORKSPACES } from '$data/workspaces'
  import { HEIGHT, STILL, WIDTH } from '$lib/docks'
  import { i18n } from '$lib/i18n/context'
  import { ArrowDownToLine, MousePointerClick, PanelsTopLeft, RotateCcw } from '@lucide/svelte'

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
  // twice the size, where the workspace has one. `url` in stage-capture.ts makes
  // the same choice, and a different answer there costs a second download.
  // Both measure the stage: a cropped look draws the image wider than it.
  // The player waits on the title rather than a clock of its own. Firefox on
  // a cold load can start the title's rise well after the capture arrives, and
  // the player then came in over an empty hero. `TITLE_HALF` is how far into
  // its `rise-in` (delay included) the title reads, at about half strength.
  // A title still held for the first paint (`painted` below) hasn't started.
  const TITLE_HALF = 760
  const pick = `<script>(function(){var r=document.documentElement,i=document.currentScript.previousElementSibling,`
    + `l=r.dataset.look||'default',n=l+'-'+(r.classList.contains('light')?'light':'dark');`
    + `function go(){i.classList.add('ready')}`
    + `function done(){var h=document.querySelector('.opening h1');`
    + `if(!h&&document.readyState==='loading'){document.addEventListener('DOMContentLoaded',done);return}`
    + `var a=h&&h.getAnimations?h.getAnimations()[0]:null;`
    + `if(a&&a.playState==='paused'){requestAnimationFrame(done);return}`
    + `if(!a||a.playState!=='running'){go();return}setTimeout(go,Math.max(0,${TITLE_HALF}-(a.currentTime||0)))}`
    + `i.src=i.dataset.shots+n+'-'+(i.parentElement.clientWidth*devicePixelRatio>${WIDTH}&&(' '+i.dataset.sharp+' ').indexOf(' '+l+' ')>=0?${WIDTH * 2}:${WIDTH})+'.webp';i.onload=done;if(i.complete&&i.naturalWidth)done()})()<\/script>`

  // Starts the capture from the head, before the stylesheets arrive. `pick`
  // can't run until they have, since it measures the stage. Without layout
  // the only sure answer is the smaller file: above 950px the stage is never
  // wider than 80vw, so a viewport that keeps that under WIDTH device pixels,
  // with a pixel spare for clientWidth's rounding, gets WIDTH from `pick` too.
  // Wider screens wait for `pick`, or a wrong guess would cost a second
  // download. Phones wait too: on a throttled 4G line the capture finished
  // last wherever it started, so the head start bought nothing there.
  const early = `<script>(function(){var r=document.documentElement;`
    + `if(!matchMedia('(min-width:951px) and (max-width:'+(${WIDTH}/devicePixelRatio-1)/0.8+'px)').matches)return;`
    + `var l=document.createElement('link');l.rel='preload';l.as='image';l.fetchPriority='high';`
    + `l.href='${shots}'+(r.dataset.look||'default')+'-'+(r.classList.contains('light')?'light':'dark')+'-${WIDTH}.webp';`
    + `document.head.append(l)})()<\/script>`

  // ── Intro clock ──

  // A CSS animation counts from the first style pass, and the first paint can
  // come a second later. On the live site WebKit painted over a second after
  // the title's rise had started, so the wash and the title were already up
  // when the page appeared and only the player still moved. The intro is held
  // on its first frame until the first paint with content puts `painted` on
  // the root. A browser without paint timing starts it on its first frame,
  // and the timer keeps the title from staying hidden if neither fires.
  const painted = `<script>(function(){var r=document.documentElement,P=window.PerformanceObserver;`
    + `function go(){r.classList.add('painted')}setTimeout(go,3000);`
    + `if(P&&P.supportedEntryTypes&&P.supportedEntryTypes.indexOf('paint')>=0)`
    + `new P(function(l,o){if(l.getEntriesByName('first-contentful-paint').length){o.disconnect();go()}}).observe({type:'paint',buffered:true});`
    + `else requestAnimationFrame(go)})()<\/script>`

  // ── Players that stay whole ──

  // Crops the capture to the part STILL names, for the workspaces whose
  // player never comes apart. The image is taken out of the flow so the
  // frame keeps its own size, then scaled and moved in percentages, so one
  // rule holds at every size and for both capture sizes. Only the scripted
  // image: the noscript copy is always Default's.
  function cropRule(scope: string, part: Rect): string {
    const width = WIDTH / part.w * 100
    const x = -part.x / WIDTH * 100
    const y = -part.y / HEIGHT * 100

    return `${scope} #top .stage>img[data-stage-shot]{position:absolute;top:0;left:0;width:${width}%;`
      + `max-width:none;height:auto;translate:${x}% ${y}%}`
  }

  // The controls go too, so there's nothing to tab to. A part that runs past
  // the capture's foot fades the capture out, so the frame ends on the hero's
  // own background and not on a hard edge.
  function stillRules(look: string, part: Rect): string {
    const scope = `html[data-look='${look}']`
    const rules = [
      `${scope} #top .stage{overflow:clip;border-radius:var(--preview-radius,8px)}`,
      `${scope} #top .editors button{display:none}`,
      cropRule(scope, part),
    ]

    if (part.y + part.h > HEIGHT)
      rules.push(`${scope} #top .stage>img[data-stage-shot]{mask-image:linear-gradient(#000 85%,transparent)}`)

    return rules.join('')
  }

  // The tag name is spliced in: a literal style tag in here ends the script
  // section for svelte-check, even though the compiler takes it.
  const tag = 'style'
  const still = `<${tag}>${Object.entries(STILL).map(([look, part]) => stillRules(look, part)).join('')}</${tag}>`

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
    + `if(v){f(h.children[0],v.head.slice(0,-1));f(h.children[1],v.head.slice(-1))}`
    + `var c=getComputedStyle(h),a=h.children[0].offsetWidth,b=h.children[1].offsetWidth,`
    + `w=(c.flexDirection==='column'?Math.max(a,b):a+b+parseFloat(c.columnGap))/(parseFloat(o.style.getPropertyValue('--shrink'))||1),`
    + `m=parseFloat(getComputedStyle(o).getPropertyValue('--room'))*h.offsetWidth;`
    + `if(w)o.style.setProperty('--shrink',String(Math.min(1,Math.floor(m/w*1000)/1000)))})()<\/script>`

  // It also stacks a hidden copy of every workspace's lede in the same cell.
  // On a phone the ledes run from four lines to six, and the hero centres its
  // content, so each switch moved the player, the title and the buttons.
  const swapLede = `<script>(function(){var p=document.currentScript.previousElementSibling,`
    + `h=JSON.parse(document.querySelector('[data-heads]').dataset.heads),v=h[document.documentElement.dataset.look];`
    + `if(v)p.textContent=v.lede;`
    + `for(var k in h){var g=document.createElement('span');g.className='ghost';g.setAttribute('aria-hidden','true');`
    + `g.textContent=h[k].lede;p.parentElement.append(g)}})()<\/script>`
</script>

<svelte:head>
  <!-- eslint-disable-next-line svelte/no-at-html-tags -->
  {@html early}
  <!-- eslint-disable-next-line svelte/no-at-html-tags -->
  {@html painted}
</svelte:head>

<!-- eslint-disable-next-line svelte/no-at-html-tags -->
{@html still}

<section class="opening" id="top">
  <div class="art" aria-hidden="true" data-ridges></div>

  <!-- The lead-in and the coloured phrase at one size, one line on a desktop
       and two on a phone. -->
  <h1 data-heads={JSON.stringify(heads)}>
    <span class="lead-in">{#each lead as [text, em], i (i)}{#if em}<em>{text}</em>{:else}{text}{/if}{/each}</span>
    <span class="end">{#if end[1]}<em>{end[0]}</em>{:else}{end[0]}{/if}</span>
  </h1>
  <!-- eslint-disable-next-line svelte/no-at-html-tags -->
  {@html swapHead}

  <div class="pitch">
    <div class="lede">
      <p data-lede>{t('home-hero.lede')}</p>
      <!-- eslint-disable-next-line svelte/no-at-html-tags -->
      {@html swapLede}
    </div>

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
    {#each oneClickAssets(release) as asset (asset.name)}
      <a hidden href={asset.url} data-download-asset={asset.platform} data-download-arch={asset.arch} data-platform-label={PLATFORM_BY_ID[asset.platform].label}>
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
      click and trades their places. An illustration of a workspace coming
      apart, with none of the app's own editing behind it.
    -->
    <div
      class="stage"
      role="group"
      tabindex="-1"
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
      <span class="cue" aria-hidden="true">
        <MousePointerClick size={19} aria-hidden="true" />
        {t('home-stage-edit')}
      </span>
    </div>

    <div class="editors">
      <button class="reset" type="button" aria-label={t('home-stage-reset')} title={t('home-stage-reset')} data-stage-reset hidden>
        <RotateCcw size={16} aria-hidden="true" />
      </button>
      <button class="edit" type="button" data-stage-edit>
        <PanelsTopLeft size={16} aria-hidden="true" />
        <span>{t('home-stage-edit')}</span>
      </button>
    </div>
  </div>
</section>

<style>
  /* The bottom of the full-size player disappears behind the title. The
     first two rows are also the space the whole player fits into while editing.
     Neither state moves the download links or the section after this one. */
  .opening {
    position: relative;
    isolation: isolate;
    /* home.js sets --shrink when a workspace's title would otherwise take
       more than --room of its width. */
    --head: min(9.6vw, 17svh, 193px);
    --type: calc(var(--head) * var(--shrink, 1));
    --room: 0.96;
    --gap-copy: clamp(18px, 1.8vw, 36px);
    --air: clamp(22px, 3.5svh, 54px);
    --settle: ease-in-out;

    display: grid;
    grid-template-columns: 100%;
    grid-template-rows: minmax(min(24vw, 32svh, 560px), 1fr) auto auto;
    align-items: start;
    justify-items: center;
    overflow: clip;
    min-height: calc(100svh + var(--blend, 0px));
    /* The artwork runs up underneath the header. */
    margin-top: calc(-1 * var(--mast) - 1px);
    padding: calc(var(--mast) + var(--air)) var(--edge) calc(var(--bar) + var(--air) + var(--blend, 0px));
    background: var(--bg-plate);
    color: var(--text-bright);
  }

  /* Anchor the blur to the type so the sharp part of the artwork survives
     changes in the length of the copy. The colour wash also works without
     backdrop-filter and keeps the downloads on solid ground. */
  .opening::before {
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
    transition: opacity 0.65s ease;
  }

  /* The intro runs as one-shot animations: the wash, then the capture, then
     the copy. A transition set for the intro would replace the ones the
     editing state relies on. */
  :global(html.js) .opening::before {
    animation: fade-in 0.45s ease backwards;
  }

  @keyframes fade-in {
    from {
      opacity: 0;
    }
  }

  @keyframes rise-in {
    from {
      opacity: 0;
      translate: 0 18px;
    }
  }

  .opening:has(.stage:global(.active))::before {
    opacity: 0;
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
    grid-area: 1 / 1 / 3;
    inset: calc(-1 * var(--mast) - var(--air)) calc(-1 * var(--edge)) -6%;
    justify-self: stretch;
    align-self: stretch;
    mask-image: linear-gradient(transparent, black 22% 78%, transparent);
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

  /* Llama's lines and glow come one pixel to a cell. The glow is drawn on a
     canvas of its own, in place of the gradients below. */
  .art:global(.pixelated) :global(canvas) {
    image-rendering: pixelated;
  }

  .art :global(canvas.glow) {
    filter: hue-rotate(var(--hue)) saturate(var(--sat));
  }

  .art:global(.pixelated)::before {
    background: none;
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
      radial-gradient(ellipse 43% 52% at 31% 57%, var(--glow), transparent),
      radial-gradient(ellipse 46% 51% at 71% 46%, var(--glow), transparent),
      var(--mountains) center / cover no-repeat;
    filter: hue-rotate(var(--hue)) saturate(var(--sat));
    transition:
      filter 0.45s ease,
      opacity 0.35s ease;
  }

  /* The wipe already blends the two views. Avoid also filtering the
     entire glow on every frame of that transition. */
  :global(html:active-view-transition) .art::before {
    transition: none;
  }

  .art::after {
    background: var(--texture);
    mask-image: linear-gradient(115deg, transparent 25%, black 80%);
  }

  :global([data-look='default']) .art::after {
    background: radial-gradient(ellipse 56% 60% at 50% 48%, #ffbd00cf, #ff9d0059 64%, transparent);
    mask-image: none;
  }

  :global([data-look='critters']) .art::after {
    opacity: 0.38;
  }

  :global([data-look='diffuse']) .art::before {
    opacity: 0.08;
  }

  /* ── Title ── */

  h1 {
    position: relative;
    z-index: 2;
    display: flex;
    grid-area: 2 / 1;
    align-items: center;
    justify-content: center;
    /* A word space between the two parts. */
    gap: 0.25em;
    width: 100%;
    /* Full size, so a shrunk title never moves what's below. */
    min-height: calc(0.94 * var(--head));
    color: inherit;
    font: 750 var(--type) / 0.94 var(--font-display);
    font-variation-settings: 'wdth' 80;
    letter-spacing: -0.06em;
    text-wrap: wrap;
    transform-origin: left bottom;
    transition: transform 0.5s var(--settle), opacity 0.3s var(--settle);
  }

  :global(html.js) .opening :is(h1, .pitch, .editors) {
    animation: rise-in 0.65s ease 0.5s backwards;
  }

  /* app.scss gives everything a 0.01ms transition under reduced motion, so a
     new --shrink would land a frame late and a second fit in that frame
     would measure the old size. */
  h1 :global(*) {
    transition-property: none;
  }

  .lead-in,
  .end {
    margin-left: -0.045em;
  }

  /* One line, like the phrase. The row mustn't squeeze it before the fit
     measures it. */
  .lead-in {
    flex: none;
    white-space: nowrap;
    font-weight: 690;
    font-variation-settings: 'wdth' 78;
    letter-spacing: -0.055em;
  }

  /* One line, always. A long one shrinks the type rather than wrapping. */
  .end {
    flex: none;
    white-space: nowrap;
    font-weight: 895;
    letter-spacing: -0.055em;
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
    color: var(--accent);
    font-style: normal;
    font-variation-settings: 'wdth' 108;
    transform: skewX(-10deg);
  }

  .end :global(em) {
    font-variation-settings: 'wdth' 104;
    transform: skewX(-12deg);
  }

  /* Phosphor is a terminal. Its emphasis is the mono face, upright. */
  :global([data-look='phosphor']) h1 :global(em) {
    font-family: var(--font-mono);
    font-size: 0.89em;
    transform: none;
  }

  /* The pixel faces take none of the tight tracking. */
  :global(html:is([data-look='phosphor'], [data-look='critters'])) h1 span {
    letter-spacing: 0;
  }

  /* Without the fitter the title can use as many lines as it needs. */
  :global(html:not(.js)) h1 {
    flex-wrap: wrap;
    text-align: center;
  }

  :global(html:not(.js)) :is(.lead-in, .end),
  :global(html:not(.js)) :is(.lead-in, .end) :global(em) {
    max-width: 100%;
    white-space: normal;
  }

  /* ── Pitch ── */

  .pitch {
    position: relative;
    z-index: 2;
    display: grid;
    grid-area: 3 / 1;
    grid-template-columns: minmax(0, 1fr) minmax(0, 44%);
    align-items: center;
    gap: 12px 5%;
    width: 100%;
    margin-top: var(--gap-copy);
  }

  .lede {
    display: grid;
    grid-row: span 2;
    align-items: center;
    max-width: 66ch;
    color: var(--text);
    font-size: clamp(16px, 1.18vw, 23px);
    line-height: 1.4;
    text-wrap: pretty;
  }

  .lede p {
    margin: 0;
  }

  /* The inline script's copies of the other workspaces' ledes. They only
     hold the height on a phone. */
  .lede :global(.ghost) {
    display: none;
  }

  .actions {
    display: flex;
    flex-wrap: wrap;
    justify-content: end;
    align-self: end;
    gap: 10px;
  }

  /* Matches the primary button's box, so the two sit as a pair. */
  .all {
    display: flex;
    align-items: center;
    padding: 0.83em 1.3em;
    border-radius: var(--download-radius, 5px);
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
    justify-content: end;
    align-self: start;
    gap: 0.4em 1.3em;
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

  .showcase {
    --rest: min(100cqw, (100cqh + var(--head) * 1.25) * 1416 / 876);
    --fitted: min(94cqw, (100cqh - 24px) * 1416 / 876);
    /* Both widths refer to the showcase. tan(atan2(y,x)) gives y/x
       even in browsers that can't divide two lengths in calc(). */
    --fit: tan(atan2(var(--fitted), var(--rest)));
    --settle-time: 0.5s;

    position: relative;
    grid-area: 1 / 1 / 3;
    align-self: stretch;
    width: min(100%, 80vw, 1560px);
    min-width: 0;
    container-type: size;
  }

  .stage {
    --window-radius: var(--preview-radius, clamp(4px, 0.55vw, 11px));

    position: relative;
    width: var(--rest);
    margin: 0 auto;
    aspect-ratio: 1416 / 876;
    border-radius: var(--window-radius);
    transform-origin: center top;
    transition: transform var(--settle-time) var(--settle), top var(--settle-time) var(--settle);
  }

  /* A tall, narrow window leaves the player shorter than the space above
     the copy, so it drops until its foot reaches the title's. Editing scales
     it from the top, so it rises back first. */
  @media (min-width: 951px) {
    .stage {
      --tuck: max(0px, 100cqh - var(--rest) * 876 / 1416);

      top: var(--tuck);
    }

    .stage:global(.active) {
      top: 0;
    }
  }

  /* Retire the single window shadow before gaps open between panels. */
  .stage:not(:global(.cut)),
  .stage:global(.cut)::before {
    box-shadow: 0 12px 54px #0004;
  }

  .stage:global(.cut)::before {
    content: '';
    position: absolute;
    inset: 0;
    border-radius: inherit;
    pointer-events: none;
    transition: opacity 0.16s var(--settle) calc(var(--settle-time) * 0.6);
  }

  .stage:global(.active.cut)::before,
  .stage:global(.peek.cut)::before {
    opacity: 0;
    transition: opacity 0.1s;
  }

  /* Keep every panel at its original layout size throughout the move. */
  .stage:global(.active) {
    transform: scale(var(--fit));
  }

  :global(html.js) .stage {
    cursor: pointer;
  }

  /* Centre the hint in the visible part of the player above the title. */
  .cue {
    position: absolute;
    top: min(50%, (100cqh - 0.94 * var(--head) - var(--tuck, 0px)) / 2);
    left: 50%;
    translate: -50% -50%;
    display: flex;
    align-items: center;
    gap: 8px;
    width: max-content;
    padding: 11px 17px;
    border-radius: 999px;
    background: var(--accent);
    color: var(--text-on-accent);
    box-shadow: 0 4px 20px #0005;
    font: 620 14px var(--font-sans);
    pointer-events: none;
    opacity: 0;
    transition: opacity 0.2s;
  }

  .stage:global(.hint) .cue {
    opacity: 1;
  }

  @media (prefers-reduced-motion: no-preference) {
    .stage:global(.hint) .cue {
      animation: cue-in 0.4s 0.55s var(--settle) backwards;
    }

    .stage:global(.hint) .cue::after {
      content: '';
      position: absolute;
      inset: 0;
      border: 2px solid var(--accent);
      border-radius: inherit;
      animation: cue-ring 1.2s 0.85s ease-out 2 both;
    }
  }

  @keyframes cue-in {
    from {
      opacity: 0;
      transform: scale(0.75);
    }
  }

  @keyframes cue-ring {
    to {
      inset: -18px;
      opacity: 0;
    }
  }

  .shot {
    display: block;
    width: 100%;
    height: auto;
    border-radius: inherit;
  }

  /* The whole player waits for its capture, then comes in as one piece behind
     the wash. On the image alone, the frame's shadow shows first and the
     capture slides into it. */
  :global(html.js) .stage:has(> .shot[data-stage-shot]:global(:not(.ready))) {
    opacity: 0;
  }

  :global(html.js) .stage:has(> .shot[data-stage-shot]:global(.ready)) {
    animation: player-in 0.65s ease 0.3s backwards;
  }

  /* Solid a third of the way in. Fading for the whole rise leaves the player
     see-through for most of a second. */
  /* A filter and `top` rather than opacity and translate. With those, Firefox
     on a cold load blurred the band under the title only after the player had
     finished coming in. */
  @keyframes player-in {
    from {
      top: calc(var(--tuck, 0px) + 18px);
      filter: opacity(0);
    }

    35% {
      filter: opacity(1);
    }
  }

  /* Each selector is its animation's rule plus `:not(.painted)`, so it wins
     over the shorthand, which sets the play state back to running. */
  :global(html.js:not(.painted)) .opening::before,
  :global(html.js:not(.painted)) .opening :is(h1, .pitch, .editors),
  :global(html.js:not(.painted)) .stage:has(> .shot[data-stage-shot]:global(.ready)) {
    animation-play-state: paused;
  }

  @media (prefers-reduced-motion: reduce) {
    :global(html.js) .opening::before,
    :global(html.js) .opening :is(h1, .pitch, .editors),
    :global(html.js) .stage:has(> .shot[data-stage-shot]:global(.ready)) {
      animation: none;
    }
  }

  .stage:global(.cut) .shot {
    opacity: 0;
  }

  /* At rest the panels are hidden, so the capture has to come back. It
     waits until they've settled, or it would show through the gaps. */
  .stage:global(.cut.original:not(.active, .peek)) .shot {
    opacity: 1;
    transition: opacity 0s var(--settle-time);
  }

  /* The scripted image has no src until the inline script runs. Without
     scripts it would print its alt text above the noscript copy. */
  :global(html:not(.js)) .shot[data-stage-shot] {
    display: none;
  }

  /* Use the original capture at rest to avoid seams at fractional sizes.
     Once the reader swaps a pair, keep their arrangement instead. */
  .stage:global(.original:not(.active, .peek)) .parts {
    visibility: hidden;
    transition: visibility 0s var(--settle-time);
  }

  @media (prefers-reduced-motion: reduce) {
    .showcase {
      --settle-time: 0s;
    }
  }

  .parts {
    position: absolute;
    inset: 0;
    pointer-events: none;
  }

  /* The outer corners stay rounded throughout. Only the edges that touch
     another panel straighten as the pieces come back together. */
  .parts :global(canvas) {
    --inner-radius: 0px;

    position: absolute;
    transition:
      left 0.34s var(--settle),
      top 0.34s var(--settle),
      transform 0.38s var(--settle),
      border-radius 0.38s var(--settle);
  }

  /* Hint at the seams without moving the title or revealing the controls. */
  .stage:global(.peek) .parts :global(canvas) {
    --inner-radius: var(--window-radius);

    transform: translate(calc(var(--dx) * 260px), calc(var(--dy) * 340px)) scale(0.998, 0.996);
    transition-duration: 0.34s, 0.34s, 0.24s, 0.24s;
  }

  .parts:global(.editing) :global(canvas) {
    --inner-radius: var(--window-radius);

    transform: translate(calc(var(--dx) * var(--rest)), calc(var(--dy) * var(--rest))) scale(0.985, 0.975);
    box-shadow: 0 6px 18px #0005;
    transition-delay: 0s, 0s, 0.06s, 0.06s;
  }

  .parts :global(button) {
    --handle-delay: 0s;

    position: absolute;
    z-index: 1;
    display: grid;
    place-items: center;
    /* Cancel the parent's scale for the swap controls. */
    width: calc(clamp(30px, var(--fitted) * 0.06, 46px) / var(--fit));
    aspect-ratio: 1;
    padding: 0;
    border: none;
    border-radius: 50%;
    background: var(--accent);
    box-shadow: 0 2px 14px #0009;
    color: var(--text-on-accent);
    cursor: pointer;
    pointer-events: none;
    visibility: hidden;
    opacity: 0;
    transform: translate(-50%, -50%) scale(0.62);
    transition:
      left 0.34s var(--settle),
      top 0.34s var(--settle),
      visibility var(--hide-time, 0.2s),
      opacity 0.2s var(--settle) var(--handle-delay),
      transform 0.2s var(--settle) var(--handle-delay);
  }

  .parts :global(button:enabled) {
    --hide-time: 0s;

    pointer-events: auto;
    visibility: visible;
    opacity: 1;
    transform: translate(-50%, -50%) scale(1);
  }

  .parts :global(button:hover) {
    background: white;
    color: #101010;
  }

  .parts :global(button:focus-visible) {
    outline-color: var(--text-bright);
  }

  .parts :global(button svg) {
    width: calc(18px / var(--fit));
    height: calc(18px / var(--fit));
  }

  @media (prefers-reduced-motion: no-preference) {
    .parts :global(button:enabled) {
      --handle-delay: 0.16s;
    }
  }

  .editors,
  .editors button {
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .editors {
    position: absolute;
    top: 8px;
    right: 8px;
    gap: 6px;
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
    white-space: nowrap;
    cursor: pointer;
  }

  .editors button[hidden],
  :global(html:not(.js)) .editors button {
    display: none;
  }

  .editors button:hover {
    color: var(--accent-text);
  }

  .editors .reset {
    width: 40px;
    padding: 0;
  }

  .opening:has(.stage:global(.active)) h1 {
    pointer-events: none;
  }

  @media (hover: hover) and (pointer: fine) {
    /* Stay in keyboard order on a desktop even when a mouse is attached. */
    .edit:not(:focus-visible) {
      clip-path: inset(50%);
      position: absolute;
      width: 1px;
      height: 1px;
      padding: 0;
    }
  }

  @media (min-width: 951px) {
    /* Once panels have been swapped the reset button stays up at rest, where
       the corner of the showcase is the capture's window controls. It waits
       beside the player instead, level with the tucked frame's top. */
    .showcase:not(:has(.stage:global(.active))):has(.reset:not([hidden])) .editors {
      top: max(0px, 100cqh - var(--rest) * 876 / 1416);
      left: calc(50% + var(--rest) / 2 + 24px);
      right: auto;
    }

    .showcase:has(.stage:global(.active)) .editors {
      top: 0;
      left: calc(50% + var(--fitted) / 2 + 24px);
      right: auto;
    }

    .lede {
      transition: opacity 0.24s var(--settle) 0.16s;
    }

    .opening:has(.stage:global(.active)) .lede {
      opacity: 0;
      transition-delay: 0s;
    }

    /* The smaller title settles into the space left by the paragraph. */
    .opening:has(.stage:global(.active)) h1 {
      transform: translateY(calc(var(--gap-copy) + 0.46 * var(--head))) scale(0.44);
    }
  }

  @media (max-width: 950px) {
    .cue {
      top: 22vw;
    }

    .opening {
      --head: min(14vw, 110px);
      --room: 0.96;
      --air: clamp(16px, 4vw, 32px);

      grid-template-rows: 44vw auto auto;
      align-content: center;
    }

    /* WebKit leaves backdrop-filter out of view transition snapshots, so a
       blur would drop out for the length of the wipe. The wash starts higher
       and turns solid where the title's row begins, covering the player and
       the ridges together. A mask on the player lets the ridges through. */
    .opening::before {
      top: calc(-1.5 * var(--head));
      background: linear-gradient(
        transparent,
        color-mix(in srgb, var(--bg-plate) 22%, transparent) calc(0.45 * var(--head)),
        color-mix(in srgb, var(--bg-plate) 78%, transparent) calc(1.05 * var(--head)),
        var(--bg-plate) calc(1.5 * var(--head))
      );
      backdrop-filter: none;
      mask-image: none;
    }

    h1 {
      flex-direction: column;
      gap: 0.06em;
      min-height: calc(1.94 * var(--head));
      transform-origin: center bottom;
    }

    .showcase {
      --fitted: min(92cqw, (100cqh - 64px) * 1416 / 876);

      width: 96vw;
    }

    .opening:has(.stage:global(.active)) h1 {
      transform: translateY(18px) scale(0.8);
      opacity: 0;
    }

    .pitch {
      grid-template-columns: 100%;
      justify-items: center;
    }

    .actions,
    .platforms {
      justify-content: center;
    }

    .lede {
      grid-row: 1;
      margin-bottom: 7px;
      text-align: center;
      text-wrap: balance;
    }

    .lede > :global(*) {
      grid-area: 1 / 1;
    }

    .lede :global(.ghost) {
      display: block;
      visibility: hidden;
    }

    .showcase:has(.stage:global(.active)) .editors {
      top: calc(var(--fitted) * 876 / 1416 + 18px);
      right: calc(50% - var(--fitted) / 2);
    }

    /* Keep the icon-only edit button's full accessible name. */
    .editors button {
      min-width: 42px;
      padding-inline: 12px;
    }

    .edit:not(:focus-visible) span {
      position: absolute;
      width: 1px;
      height: 1px;
      clip-path: inset(50%);
      overflow: hidden;
    }

    .actions a {
      padding-inline: 1em;
      font-size: 16px;
    }

    /* The pair shares a line only with a few pixels to spare, so the
       fallback face and a half-loaded Golos make the same call as the loaded
       one. The row is centred, so the padding itself never shows. */
    .actions {
      padding-inline: 3px;
    }
  }
</style>
