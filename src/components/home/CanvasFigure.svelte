<script lang="ts">
  import { i18n } from '$lib/i18n/context'

  const { t } = i18n()

  // rox's own camera: a 1920 by 1080 stage and a 35 degree field of view, the
  // defaults in rox-canvas/src/state.rs. CSS perspective at
  // (height / 2) / tan(fov / 2) is the same projection as rox-canvas's View.
  const FOCAL = 540 / Math.tan((35 / 2) * Math.PI / 180)

  // Every item's tag is drawn larger the deeper it sits, so all of them land
  // near one size on screen.
  const reach = (z: number): number => (FOCAL - z) / FOCAL

  // Stage outlines receding behind the items, in stage units.
  const OUTLINES = [-700, -1400, -2100, -2800, -3500]

  // The render target's stand-in for a renderer: a bass hump and a top that
  // falls away. Drawn, not measured.
  const BARS = Array.from({ length: 28 }, (_, i) => {
    const x = i / 27
    const height = 0.28 + 0.62 * Math.exp(-((x - 0.12) ** 2) / 0.02) + 0.22 * (1 - x) + 0.08 * Math.sin(i * 2.3)
    return {
      height: Math.min(0.96, height),
      seconds: 2.6 + (i * 7 % 11) * 0.27,
      delay: -((i * 13 % 17) * 0.31),
    }
  })

  // The time route's trace: Shape::Sine, 0.5 - 0.5 cos, two periods wide so it
  // can scroll one period and start over. Shifted half a period so the
  // playhead in the middle reads 0 on the first frame, as the image does.
  const TRACE = Array.from({ length: 129 }, (_, i) => {
    const x = i / 128 * 240
    const y = 20 - 16 * (0.5 - 0.5 * Math.cos(2 * Math.PI * (x - 60) / 120))
    return `${i ? 'L' : 'M'}${x.toFixed(1)} ${y.toFixed(2)}`
  }).join(' ')
</script>

<!--
  The Canvas tab's figure: five items at different depths under one camera,
  two of them moved by routes. Without the script it holds its first frame.
-->
<div class="depth" role="img" aria-label={t('home-canvas.alt')} data-depth>
  <div class="space" aria-hidden="true" style:--focal={FOCAL}>
    <div class="floor"></div>

    {#each OUTLINES as z, i (z)}
      <div class="outline" style:--z={z} style:--fade={1 - i / OUTLINES.length}></div>
    {/each}

    <div class="item shader" style:--x={1150} style:--y={-260} style:--z={-1700} style:--w={1000} style:--h={1000} style:--ry="-44deg" style:--k={reach(-1700)}>
      <span class="tag"><b>04</b>{t('home-canvas-fig.shader')}</span>
      <div class="field">
        <div class="sweep"></div>
      </div>
    </div>

    <div class="item grid" style:--x={-420} style:--y={-200} style:--z={-1100} style:--w={1000} style:--h={600} style:--k={reach(-1100)}>
      <span class="tag"><b>01</b>{t('home-canvas-fig.grid')}</span>
      <div class="dock">
        <div class="cell head"></div>
        <div class="cell side"><i></i><i></i><i></i><i></i><i></i><i></i></div>
        <div class="cell main"><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i></div>
        <div class="cell foot"><i></i></div>
      </div>
    </div>

    <div class="item image" style:--x={250} style:--y={-30} style:--z={-450} style:--w={520} style:--h={520} style:--ry="-34deg" style:--k={reach(-450)}>
      <div class="turn">
        <span class="tag"><b>02</b>{t('home-canvas-fig.image')}</span>
        <div class="picture"></div>
      </div>
    </div>

    <div class="item target" style:--x={-640} style:--y={70} style:--z={-200} style:--w={640} style:--h={360} style:--ry="30deg" style:--k={reach(-200)}>
      <span class="tag"><b>05</b>{t('home-canvas-fig.target')}</span>
      <div class="bars">
        {#each BARS as bar, i (i)}
          <i style:--bar={bar.height} style:--t="{bar.seconds}s" style:--d="{bar.delay}s"></i>
        {/each}
      </div>
    </div>

    <div class="item text" style:--x={-330} style:--y={370} style:--z={140} style:--w={760} style:--h={160} style:--ry="12deg" style:--k={reach(140)}>
      <span class="tag"><b>03</b>{t('home-canvas-fig.text')}</span>
      <span class="line" lang="en">%title%</span>
    </div>
  </div>

  <div class="hud" aria-hidden="true">
    <div class="camera">
      <svg viewBox="0 0 40 24">
        <path d="M2 12 L38 6.3 M2 12 L38 17.7" />
        <path d="M2 12 H38" class="axis" />
      </svg>
      <span>{t('home-canvas-fig.camera')}</span>
      <span>{t('home-canvas-fig.fov')} 35°</span>
    </div>

    <span class="stage">{t('home-canvas-fig.stage')} 1920 × 1080</span>

    <span class="cross"></span>

    <div class="routes">
      <div class="route">
        <span class="kind">{t('home-canvas-fig.time')}</span>
        <span class="trace">
          <svg viewBox="0 0 240 24" preserveAspectRatio="none">
            <path d={TRACE} />
          </svg>
          <i class="head"></i>
        </span>
        <span class="what">{t('home-canvas-fig.sine')} 4 s</span>
        <span class="to">02 {t('home-canvas-fig.rotation-y')}</span>
      </div>
    </div>
  </div>
</div>

<style>
  .depth {
    --stage-cell: #0d0d0d;

    position: absolute;
    inset: 0;
    overflow: hidden;
    container-type: size;
    background: var(--stage-surface);
    color: var(--accent-text);
  }

  :global(html.light) .depth {
    --stage-cell: var(--bg-root);
  }

  :global(html.light) .sweep {
    mix-blend-mode: multiply;
  }

  /* ── The scene ── */

  /* One stage unit. The frame is 16:9, so 1920 units across is 1080 down. */
  .space {
    --u: calc(100cqw / 1920);

    position: absolute;
    inset: 0;
    perspective: calc(var(--focal) * var(--u));
    perspective-origin: 50% 50%;
    transform-style: preserve-3d;
  }

  .space > div {
    position: absolute;
    top: 50%;
    left: 50%;
    transform-style: preserve-3d;
  }

  .item {
    width: calc(var(--w) * var(--u));
    height: calc(var(--h) * var(--u));
    transform:
      translate(-50%, -50%)
      translate3d(calc(var(--x) * var(--u)), calc(var(--y) * var(--u)), calc(var(--z) * var(--u)))
      rotateY(var(--ry, 0deg));
  }

  .tag {
    position: absolute;
    bottom: 100%;
    left: 0;
    display: flex;
    gap: 0.7em;
    margin-bottom: calc(10 * var(--u) * var(--k));
    padding: 0.25em 0.6em;
    background: var(--accent);
    color: var(--text-on-accent);
    font: 600 calc(max(24 * var(--u), 6.5px) * var(--k)) / 1 var(--font-mono);
    letter-spacing: 0.08em;
    text-transform: uppercase;
    white-space: nowrap;
  }

  .tag b {
    font-weight: 600;
    opacity: 0.55;
  }

  /* The floor under the stage, and the stage's outline at steps of depth. */
  .floor {
    width: calc(7000 * var(--u));
    height: calc(7000 * var(--u));
    background:
      repeating-linear-gradient(90deg, color-mix(in srgb, var(--accent-text) 42%, transparent) 0 1px, transparent 1px calc(240 * var(--u))),
      repeating-linear-gradient(0deg, color-mix(in srgb, var(--accent-text) 42%, transparent) 0 1px, transparent 1px calc(240 * var(--u)));
    background-position: center;
    mask-image: linear-gradient(to bottom, transparent, #000 70%, #000 82%, transparent);
    transform: translate(-50%, -50%) translate3d(0, calc(540 * var(--u)), calc(-2900 * var(--u))) rotateX(90deg);
  }

  .outline {
    width: calc(1920 * var(--u));
    height: calc(1080 * var(--u));
    border: 1px solid var(--accent-text);
    opacity: calc(0.12 + 0.4 * var(--fade));
    transform: translate(-50%, -50%) translateZ(calc(var(--z) * var(--u)));
  }

  /* ── Items ── */

  .grid .dock {
    display: grid;
    grid-template-columns: 30% 1fr;
    grid-template-rows: 11% 1fr 14%;
    gap: calc(10 * var(--u));
    height: 100%;
    padding: calc(10 * var(--u));
    border: 1px solid color-mix(in srgb, var(--accent-text) 70%, transparent);
    background: var(--stage-paper);
  }

  .cell {
    display: flex;
    flex-direction: column;
    gap: calc(14 * var(--u));
    padding: calc(22 * var(--u));
    border: 1px solid color-mix(in srgb, var(--accent-text) 30%, transparent);
    background: var(--stage-cell);
  }

  .cell.head,
  .cell.foot {
    grid-column: 1 / -1;
  }

  .cell.head {
    background: color-mix(in srgb, var(--accent-text) 16%, var(--stage-cell));
  }

  .cell i {
    display: block;
    height: calc(14 * var(--u));
    background: color-mix(in srgb, var(--accent-text) 26%, transparent);
  }

  .side i:nth-child(2) {
    background: var(--accent);
  }

  .main i:nth-child(odd) {
    width: 72%;
  }

  .foot {
    justify-content: center;
  }

  .foot i {
    background: linear-gradient(90deg, var(--accent-text) 38%, color-mix(in srgb, var(--accent-text) 22%, transparent) 38%);
  }

  .turn {
    position: absolute;
    inset: 0;
    transform-style: preserve-3d;
    transform-origin: 50% 50%;
    animation: turn 2s ease-in-out infinite alternate;
  }

  .picture {
    position: absolute;
    inset: 0;
    background: var(--accent);
    clip-path: polygon(0 0, 100% 0, 100% 84%, 84% 100%, 0 100%);
  }

  /* A halftone over the flat field, thinning out towards the top. */
  .picture::after {
    content: '';
    position: absolute;
    inset: 0;
    background: radial-gradient(circle, var(--text-on-accent) 0 34%, transparent 37%) 0 0 / calc(26 * var(--u)) calc(26 * var(--u));
    mask-image: linear-gradient(20deg, #000 10%, transparent 70%);
  }

  .shader .field {
    position: absolute;
    inset: 0;
    overflow: hidden;
    border: 1px solid color-mix(in srgb, var(--accent-text) 50%, transparent);
    background: repeating-radial-gradient(circle at 50% 50%, color-mix(in srgb, var(--accent-text) 55%, transparent) 0 calc(3 * var(--u)), transparent calc(3 * var(--u)) calc(36 * var(--u)));
  }

  .sweep {
    position: absolute;
    inset: -20%;
    background: conic-gradient(from 0deg, transparent 0 62%, color-mix(in srgb, var(--accent-text) 70%, transparent) 88%, var(--accent-text) 90%, transparent 90.4%);
    mix-blend-mode: screen;
    animation: sweep 24s linear infinite;
  }

  .bars {
    position: absolute;
    inset: 0;
    display: flex;
    gap: calc(6 * var(--u));
    align-items: flex-end;
    padding: calc(18 * var(--u));
    border: 1px solid var(--accent-text);
    background: color-mix(in srgb, var(--accent-text) 8%, var(--stage-surface));
  }

  .bars i {
    flex: 1;
    height: calc(var(--bar) * 100%);
    background: var(--accent);
    transform-origin: 50% 100%;
    animation: bar var(--t) ease-in-out var(--d) infinite alternate;
  }

  .text .line {
    display: block;
    color: var(--accent);
    font: 720 calc(170 * var(--u)) / 1 var(--font-display);
    font-variation-settings: 'wdth' 82;
    letter-spacing: -0.04em;
    white-space: nowrap;
  }

  /* ── Annotation, flat on the screen ── */

  .hud {
    position: absolute;
    inset: 0;
    pointer-events: none;
    font: 500 clamp(7.5px, 1.1cqw, 13px) / 1.35 var(--font-mono);
    letter-spacing: 0.08em;
    text-transform: uppercase;
  }

  .camera {
    position: absolute;
    top: 6cqh;
    left: 3.2cqw;
    display: grid;
    grid-template-columns: auto auto;
    column-gap: 0.9em;
    align-items: center;
  }

  .camera svg {
    grid-row: span 2;
    width: 3.4em;
    fill: none;
    stroke: var(--accent-text);
    stroke-width: 1;
    vector-effect: non-scaling-stroke;
  }

  .camera .axis {
    stroke-dasharray: 2 2;
    opacity: 0.6;
  }

  .camera span:last-child {
    color: var(--text);
  }

  .stage {
    position: absolute;
    top: 6cqh;
    right: 3.2cqw;
    color: var(--text);
  }

  /* The camera's axis, where every depth converges. */
  .cross {
    position: absolute;
    top: 50%;
    left: 50%;
    width: 2.4cqw;
    height: 2.4cqw;
    translate: -50% -50%;
    background:
      linear-gradient(var(--text-bright), var(--text-bright)) center / 100% 1px no-repeat,
      linear-gradient(var(--text-bright), var(--text-bright)) center / 1px 100% no-repeat;
    opacity: 0.7;
  }

  .routes {
    position: absolute;
    right: 3.2cqw;
    bottom: 6cqh;
    display: grid;
    grid-template-columns: auto 7em auto auto;
    gap: 0.5em 1em;
    align-items: center;
    padding: 0.8em 1em;
    border-right: 1px solid var(--accent-text);
    background: color-mix(in srgb, var(--stage-surface) 85%, transparent);
  }

  .route {
    display: contents;
  }

  .kind {
    padding: 0.15em 0.5em;
    background: var(--accent);
    color: var(--text-on-accent);
  }

  .what {
    color: var(--text);
  }

  .to {
    color: var(--accent-text);
  }

  .trace {
    position: relative;
    height: 1.6em;
    overflow: hidden;
    border-bottom: 1px solid var(--border);
  }

  .trace svg {
    position: absolute;
    top: 0;
    left: 0;
    width: 200%;
    height: 100%;
    fill: none;
    stroke: var(--accent-text);
    stroke-width: 1.2;
    vector-effect: non-scaling-stroke;
    animation: trace 4s linear infinite;
  }

  /* Where the route reads the wave. The image turns with what passes here. */
  .trace .head {
    position: absolute;
    top: 0;
    bottom: 0;
    left: 50%;
    width: 1px;
    background: var(--text-bright);
  }

  /* ── Motion ── */

  /* Rotation Y from 0 to the 15 degrees a new route sways by, on a 4 second
     sine. Alternating 2 second eases trace the same curve. */
  @keyframes turn {
    from { transform: rotateY(0deg); }
    to { transform: rotateY(15deg); }
  }

  @keyframes trace {
    from { transform: translateX(0); }
    to { transform: translateX(-50%); }
  }

  @keyframes sweep {
    to { transform: rotate(360deg); }
  }

  @keyframes bar {
    from { transform: scaleY(0.3); }
    to { transform: scaleY(1); }
  }

  /* home.js sets `live` while the tab is shown and on screen. Without it, or
     with reduced motion, every item holds its first frame. */
  .depth :global(*) {
    animation-play-state: paused;
  }

  .depth:global(.live) :global(*) {
    animation-play-state: running;
  }

  @media (prefers-reduced-motion: reduce) {
    .depth :global(*) {
      animation: none !important;
    }
  }

  /* ── Small frames ── */

  @container (max-width: 560px) {
    .hud {
      font-size: 7px;
    }

    .stage,
    .camera span:last-child {
      display: none;
    }

    .routes {
      grid-template-columns: auto auto;
      gap: 0.4em 0.6em;
      padding: 0.4em 0.6em;
    }

    .trace,
    .what {
      display: none;
    }
  }
</style>
