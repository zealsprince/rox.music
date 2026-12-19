<script lang="ts">
  import { i18n } from '$lib/i18n/context'
  import { BARS, BUFFER_SECS, captured, clock, MID, opening, picture, PLATE, REACH, START_SECS } from '$lib/radio'

  const { t } = i18n()

  const { station, head } = opening()
  const still = picture(station, START_SECS, head)
  const files = captured(station, START_SECS)
  const behind = START_SECS - head

  // The bars' share of their slot, in the still's 1000-wide box.
  const STEP = 1000 / BARS
  const WIDE = STEP * 0.56

  // Covers are drawn from the look's colour, turned by each song's seed.
  const angle = (seed: number): string => `${seed % 360}deg`

  const labels = {
    live: t('home-radio-fig.live'),
    play: t('home-radio-fig.play'),
    pause: t('home-radio-fig.pause'),
    on: t('home-radio-fig.on'),
    off: t('home-radio-fig.off'),
  }
</script>

{#snippet file(seed: number, len: number)}
  <li class="file" style:--turn={angle(seed)}>
    <i class="cover"></i>
    <span class="lines"><i></i><i></i></span>
    <span class="dur">{clock(len)}</span>
  </li>
{/snippet}

<!--
  The Radio tab's figure: a station arriving at the live edge on the right,
  the buffer rox holds behind it, the playhead somewhere inside, and the
  songs capture has written out below. The server renders the first frame,
  so it reads without the script. src/home/radio.ts runs it.
-->
<figure class="radio-figure" aria-label={t('home-int-radio.alt')} data-radio data-labels={JSON.stringify(labels)}>
  <div class="tape" data-radio-tape>
    <svg class="still" viewBox="0 0 1000 100" preserveAspectRatio="none" aria-hidden="true">
      <path class="lead" d="M0 {MID * 100} H{(still.lead * 1000).toFixed(1)}" />
      {#each still.spans as span, i (i)}
        <rect class="plate" class:on={span.on} x={(span.x0 * 1000 + 3).toFixed(1)} y={PLATE * 100} width={((span.x1 - span.x0) * 1000 - 6).toFixed(1)} height={(1 - PLATE) * 100} rx="12" ry="4" />
      {/each}
      {#each still.bars as bar, i (i)}
        <rect class:ahead={bar.ahead} x={(bar.x * 1000 + (STEP - WIDE) / 2).toFixed(1)} y={(MID * 100 - bar.h * REACH * 50).toFixed(1)} width={WIDE.toFixed(1)} height={(bar.h * REACH * 100).toFixed(1)} />
      {/each}
      {#each still.marks as mark (mark.start)}
        <path class="mark" d="M{(mark.x * 1000).toFixed(1)} 0 V{PLATE * 100 - 2}" />
      {/each}
    </svg>

    <div class="edge" aria-hidden="true"></div>

    <div class="lengths" aria-hidden="true" data-radio-lengths>
      {#each still.lengths as length, i (i)}
        <span class:late={length.x > 0.78} style:left="{length.x * 100}%">{length.text}</span>
      {/each}
    </div>

    <span class="live-mark" class:behind={behind > 0} aria-hidden="true" data-radio-live>{labels.live}</span>

    <span class="hover" aria-hidden="true" data-radio-hover></span>

    <div
      class="head"
      style:left="{still.head * 100}%"
      role="slider"
      tabindex="-1"
      aria-label={t('home-radio-fig.head')}
      aria-valuemin={-BUFFER_SECS}
      aria-valuemax={0}
      aria-valuenow={-behind}
      aria-valuetext="-{clock(behind)}"
      data-radio-head
    >
      <span class="pill" style:translate="{-still.head * 100}% 0" data-radio-pill>-{clock(behind)}</span>
    </div>
  </div>

  <div class="deck">
    <button type="button" class="play" aria-label={labels.pause} disabled data-radio-play>
      <svg class="icon-pause" viewBox="0 0 24 24" aria-hidden="true"><rect x="6" y="5" width="4" height="14" rx="1" /><rect x="14" y="5" width="4" height="14" rx="1" /></svg>
      <svg class="icon-play" viewBox="0 0 24 24" aria-hidden="true"><path d="M8 5.5v13a1 1 0 0 0 1.5.86l10.5-6.5a1 1 0 0 0 0-1.72L9.5 4.64A1 1 0 0 0 8 5.5z" /></svg>
    </button>
    <button type="button" class="jump" disabled data-radio-jump>{t('home-radio-fig.jump')}</button>
    <span class="buffer">{t('home-radio-fig.buffer')}<b>{BUFFER_SECS / 60} min</b></span>
  </div>

  <div class="shelf">
    <div class="shelf-head">
      <button type="button" class="switch" role="switch" aria-checked="true" disabled data-radio-capture>
        <span>{t('home-radio-fig.capture')}</span>
        <i aria-hidden="true"></i>
        <b data-radio-capture-state>{labels.on}</b>
      </button>
      <span class="pattern" lang="en">%station%/%artist% - %title%.mp3</span>
    </div>

    <ol class="files" data-radio-files>
      {#each files as song (song.start)}
        {@render file(song.seed, song.len)}
      {/each}
    </ol>
  </div>
</figure>

<style>
  .radio-figure {
    container-type: inline-size;
    position: relative;
    display: grid;
    gap: clamp(10px, 2.2cqw, 20px);
    margin: 0;
    padding: clamp(16px, 4cqw, 36px) clamp(16px, 4cqw, 36px) clamp(14px, 3.2cqw, 30px);
    border-radius: clamp(10px, 2cqw, 18px);
    background: var(--bg-plate);
    color: var(--text-bright);
    font: 500 clamp(11px, 1.75cqw, 14px) / 1.3 var(--font-mono);
    user-select: none;
    -webkit-user-select: none;
  }

  /* ── Labels ── */

  .buffer {
    display: flex;
    margin-left: auto;
    flex-wrap: wrap;
    gap: 0 0.8em;
    color: var(--text-muted);
  }

  .buffer b {
    color: var(--text-bright);
    font-weight: 600;
  }

  /* Under the live edge. rox tints LIVE with the accent at the edge and greys
     it while behind. */
  .live-mark {
    position: absolute;
    top: calc(100% + 0.5em);
    right: 0;
    display: inline-flex;
    align-items: center;
    gap: 0.5em;
    color: var(--accent-text);
    font-weight: 700;
    letter-spacing: 0.06em;
    transition: color 0.3s;
  }

  .live-mark::before {
    content: '';
    width: 0.6em;
    height: 0.6em;
    border-radius: 50%;
    background: currentColor;
  }

  .live-mark.behind {
    color: var(--text-muted);
  }

  /* ── The tape ── */

  .tape {
    position: relative;
    height: clamp(120px, 30cqw, 250px);
    margin: 2.4em 0 1.8em;
    touch-action: pan-y;
    cursor: col-resize;
  }

  .still,
  .tape :global(canvas) {
    position: absolute;
    inset: 0;
    display: block;
    width: 100%;
    height: 100%;
  }

  .tape :global(canvas) {
    opacity: 0;
    transition: opacity 0.3s;
  }

  .tape:global(.drawn) :global(canvas) {
    opacity: 1;
  }

  .tape:global(.drawn) .still {
    visibility: hidden;
  }

  .still .plate {
    fill: color-mix(in srgb, var(--text-bright) 6%, transparent);
  }

  .still .plate.on {
    fill: color-mix(in srgb, var(--accent) 16%, transparent);
  }

  .still rect:not(.plate) {
    fill: color-mix(in srgb, var(--text-muted) 55%, transparent);
  }

  /* The ink, not the fill: a pale look's colour would wash out on a light
     plate. */
  .still rect.ahead:not(.plate) {
    fill: var(--accent-text);
  }

  .still .lead {
    stroke: var(--text-faint);
    stroke-width: 1.5;
    stroke-dasharray: 5 5;
    vector-effect: non-scaling-stroke;
  }

  .still .mark {
    stroke: var(--text-bright);
    stroke-width: 2;
    vector-effect: non-scaling-stroke;
  }

  /* Where the station comes in. */
  .edge {
    position: absolute;
    top: -4%;
    right: -2px;
    bottom: -4%;
    width: 3px;
    border-radius: 2px;
    background: var(--accent);
    box-shadow: 0 0 18px 2px color-mix(in srgb, var(--accent) 55%, transparent);
  }

  .radio-figure:global(.live) .edge {
    animation: arrive 1.6s ease-in-out infinite;
  }

  @keyframes arrive {
    50% { box-shadow: 0 0 28px 5px color-mix(in srgb, var(--accent) 70%, transparent); }
  }

  /* A song on its way from the tape to the shelf. radio.ts makes it. */
  .radio-figure :global(.radio-ghost) {
    position: absolute;
    border-radius: 10px;
    background: color-mix(in srgb, var(--accent) 45%, transparent);
    transform-origin: 0 0;
    pointer-events: none;
  }

  .lengths {
    position: absolute;
    top: 100%;
    right: 0;
    left: 0;
    height: 1.8em;
    overflow: hidden;
    color: var(--text-muted);
  }

  .lengths span:global([hidden]) {
    display: none;
  }

  .lengths span {
    position: absolute;
    top: 0.5em;
    translate: -50% 0;
    white-space: nowrap;
  }

  /* The playhead: a line through the tape with its clock on top. */
  .head {
    position: absolute;
    top: -10px;
    bottom: -4px;
    width: 28px;
    margin-left: -14px;
    outline: none;
    cursor: grab;
  }

  .head::before {
    content: '';
    position: absolute;
    top: 0;
    bottom: 0;
    left: 13px;
    width: 2px;
    background: var(--text-bright);
  }

  .head::after {
    content: '';
    position: absolute;
    top: -4px;
    left: 8px;
    width: 12px;
    height: 12px;
    border-radius: 50%;
    background: var(--text-bright);
    box-shadow: 0 0 0 3px var(--bg-plate);
  }

  .head:focus-visible::after {
    box-shadow: 0 0 0 3px var(--bg-plate), 0 0 0 5px var(--accent);
  }

  .pill,
  .hover {
    position: absolute;
    bottom: calc(100% + 8px);
    padding: 0.25em 0.6em;
    border-radius: 999px;
    white-space: nowrap;
  }

  /* radio.ts slides the clock along its line, so it stays inside the frame
     at either end. */
  .pill {
    left: 14px;
    background: var(--text-bright);
    color: var(--bg-root);
    font-weight: 600;
  }

  /* Where a click would land, the way rox's seek bar shows it. */
  .hover {
    bottom: calc(100% + 18px);
    display: none;
    background: var(--bg-control);
    color: var(--text-bright);
    pointer-events: none;
  }

  .hover:global(.on) {
    display: block;
  }

  /* ── Transport ── */

  .deck {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 0.8em 1.2em;
  }

  .deck button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    border: 0;
    font: inherit;
    cursor: pointer;
    transition: opacity 0.2s, background-color 0.2s;
  }

  .play {
    width: 2.9em;
    height: 2.9em;
    border-radius: 50%;
    background: var(--accent);
    color: var(--text-on-accent);
  }

  .play svg {
    width: 52%;
    fill: currentColor;
  }

  .icon-play,
  .play:global(.paused) .icon-pause {
    display: none;
  }

  .play:global(.paused) .icon-play {
    display: block;
  }

  .jump {
    padding: 0.7em 1.2em;
    border-radius: 999px;
    background: var(--bg-control);
    color: var(--text-bright);
  }

  .deck button:hover:not(:disabled) {
    background-color: var(--accent-hover);
  }

  .jump:hover:not(:disabled) {
    color: var(--text-on-accent);
  }

  .deck button:focus-visible,
  .switch:focus-visible {
    outline: 2px solid var(--accent);
    outline-offset: 3px;
  }

  /* Without the script the controls are labels. With it, a control that has
     nothing to do dims. */
  button:disabled {
    cursor: default;
  }

  :global(.js) .jump:disabled {
    opacity: 0.4;
  }

  /* ── Capture ── */

  .shelf {
    display: grid;
    gap: 0.9em;
    padding-top: clamp(12px, 2.4cqw, 22px);
    border-top: 1px solid var(--border);
  }

  .shelf-head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: center;
    gap: 0.6em 1.5em;
  }

  .switch {
    display: inline-flex;
    align-items: center;
    gap: 0.7em;
    padding: 0;
    border: 0;
    background: none;
    color: var(--text-bright);
    font: inherit;
    cursor: pointer;
  }

  .switch i {
    position: relative;
    width: 2.4em;
    height: 1.3em;
    border-radius: 999px;
    background: var(--accent);
    transition: background-color 0.2s;
  }

  .switch i::after {
    content: '';
    position: absolute;
    top: 0.2em;
    left: 1.3em;
    width: 0.9em;
    height: 0.9em;
    border-radius: 50%;
    background: var(--text-on-accent);
    transition: left 0.2s;
  }

  .switch:global([aria-checked='false']) i {
    background: var(--bg-control-hover);
  }

  .switch:global([aria-checked='false']) i::after {
    left: 0.2em;
    background: var(--text-muted);
  }

  .switch b {
    min-width: 2.5em;
    color: var(--text-muted);
    font-weight: 500;
    text-align: left;
  }

  .pattern {
    color: var(--text-muted);
    overflow-wrap: anywhere;
  }

  .files {
    display: flex;
    gap: 0.8em;
    height: 3.6em;
    margin: 0;
    padding: 0;
    overflow: hidden;
    list-style: none;
    mask-image: linear-gradient(90deg, #000 78%, transparent);
  }

  .file {
    flex: none;
    display: flex;
    align-items: center;
    gap: 0.7em;
    width: 12.5em;
    padding: 0.45em 0.8em 0.45em 0.45em;
    border-radius: 0.7em;
    background: var(--bg-root);
  }

  .cover {
    flex: none;
    width: 2.7em;
    height: 2.7em;
    border-radius: 0.35em;
    background:
      radial-gradient(circle at 30% 30%, color-mix(in srgb, var(--accent) 80%, white) 0 18%, transparent 19%),
      linear-gradient(var(--turn), var(--accent), color-mix(in srgb, var(--accent) 30%, var(--bg-root)));
  }

  .lines {
    flex: 1;
    display: grid;
    gap: 0.4em;
  }

  .lines i {
    height: 0.45em;
    border-radius: 999px;
    background: var(--text-bright);
  }

  .lines i + i {
    width: 64%;
    background: var(--text-muted);
  }

  .dur {
    color: var(--text-muted);
  }

  /* ── Small frames ── */

  @container (max-width: 420px) {
    .lengths .late {
      display: none;
    }

    .file {
      width: 10.5em;
    }
  }
</style>
