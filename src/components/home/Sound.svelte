<script lang="ts">
  import { BANDS, crossfade, envelope, FADE_SCALE, FADE_TICKS, PRESETS, responsePath, spectrumPath } from '$lib/eq'
  import { i18n } from '$lib/i18n/context'
  import { AB_MIN, ALBUM_LUFS, clock, leveled, meter, MIXER_RATE, negotiate, REFERENCE_LUFS, signed, spatial, TRACK_SECONDS, TRACKS } from '$lib/sound'
  import { ArrowUpRight } from '@lucide/svelte'

  const { t, href } = i18n()

  const TABS = [
    { id: 'eq', label: t('home-eq') },
    { id: 'space', label: t('home-space') },
    { id: 'fade', label: t('home-fade') },
    { id: 'gain', label: t('home-gain') },
    { id: 'out', label: t('home-out') },
    { id: 'ab', label: t('home-ab') },
  ]

  // What the page opens on. home.js redraws each drawing as its controls move.
  const gains = PRESETS[0].gains
  const curve = responsePath(gains)
  const spectrum = spectrumPath(gains)
  const DB_TICKS = [12, 6, 0, -6, -12]

  const CROSSFEED = 40
  const WIDTH = 100
  const scope = spatial(CROSSFEED / 100, WIDTH / 100)

  const FADE_SECONDS = 5
  const fade = crossfade(FADE_SECONDS)

  const PREAMP = 0
  const METER_TICKS = [-30, -24, -18, -12, -6, 0]

  const FILE_RATES = [44100, 96000]
  const output = negotiate(FILE_RATES[1], 'shared', null)

  const A = 62
  const B = 78.5
  const abX = (seconds: number): number => seconds / TRACK_SECONDS * 800
  const AB_TICKS = [0, 60, 120, 180, 240]
</script>

<!--
  Six silent demonstrations. Without the script the tab row is hidden and the
  six run one under another, each with its opening drawing.
-->
<section id="sound" aria-label={t('home-sound')}>
  <span class="vertical" aria-hidden="true">{t('home-sound')}</span>

  <div class="tab-row" role="tablist" aria-label={t('home-sound.tabs')} data-tabs>
    {#each TABS as tab, i (tab.id)}
      <button
        type="button"
        role="tab"
        id="audio-{tab.id}"
        aria-selected={i === 0}
        aria-controls="audio-panel-{tab.id}"
        tabindex={i === 0 ? 0 : -1}
      >{tab.label}</button>
    {/each}
  </div>

  <div class="tab-stack">
    <!-- ── Equalizer ── -->
    <div class="slide tab-pane current" id="audio-panel-eq" role="tabpanel" aria-labelledby="audio-eq">
      <div class="story">
        <h2>{t('home-eq.title')}</h2>
        <p>{t('home-eq.body')}</p>
        <p>{t('home-eq.bands')}</p>
      </div>

      <div class="desk" data-eq>
        <div class="controls">
          <span class="caps">{t('home-eq')}</span>
          <div role="group" aria-label={t('home-eq-presets')}>
            {#each PRESETS as preset, i (preset.id)}
              <button type="button" aria-pressed={i === 0} data-eq-preset={preset.gains.join(' ')}>
                {t(`home-eq-preset.${preset.id}`)}
              </button>
            {/each}
          </div>
        </div>

        <div class="plot">
          <div class="field">
            <svg viewBox="0 0 800 240" preserveAspectRatio="none" role="img" aria-label={t('home-eq-plot')}>
              <defs>
                <linearGradient id="eq-area" x1="0" y1="0" x2="0" y2="1">
                  <stop offset="0" stop-color="currentColor" stop-opacity=".5" />
                  <stop offset="1" stop-color="currentColor" stop-opacity=".02" />
                </linearGradient>
              </defs>
              <!-- A made-up mix shaped by the curve. It sits under the response and never reaches the top. -->
              <path class="spectrum" d={spectrum} data-eq-spectrum />
              {#each DB_TICKS as db (db)}
                <path d="M0 {120 - db * 6}H800" class="grid" class:zero={db === 0} vector-effect="non-scaling-stroke" />
              {/each}
              <path d="{curve} L800 240 H0Z" fill="url(#eq-area)" data-eq-area />
              <path d={curve} stroke="currentColor" fill="none" stroke-width="2.5" vector-effect="non-scaling-stroke" data-eq-line />
            </svg>
            <div class="ticks" aria-hidden="true">
              {#each DB_TICKS as db (db)}
                <span style:top="{(120 - db * 6) / 2.4}%">{db > 0 ? '+' : ''}{db}</span>
              {/each}
            </div>
          </div>
          <div class="faders">
            {#each BANDS as hz, i (hz)}
              <label>
                <span data-eq-value>{gains[i] > 0 ? '+' : ''}{gains[i]}</span>
                <input
                  type="range"
                  min="-12"
                  max="12"
                  step="0.5"
                  value={gains[i]}
                  aria-label="{hz} Hz"
                  aria-valuetext="{gains[i]} dB"
                  data-eq-band
                />
                <span>{hz >= 1000 ? `${hz / 1000}k` : hz}</span>
              </label>
            {/each}
          </div>
        </div>
        <p class="hint">{t('home-eq-hint')}</p>
      </div>
    </div>

    <!-- ── Spatial ── -->
    <div class="slide tab-pane" id="audio-panel-space" role="tabpanel" aria-labelledby="audio-space">
      <div class="story">
        <h2>{t('home-space.title')}</h2>
        <p>{t('home-space.body')}</p>
        <p>{t('home-space.surround')}</p>
      </div>

      <div class="desk" data-space>
        <div class="cap"><span>{t('home-space-scope')}</span><span>0.26 ms / 700 Hz</span></div>
        <div class="scope-row">
          <svg class="scope" viewBox="0 0 300 300" role="img" aria-label={t('home-space-plot')}>
            <g class="grid">
              <circle cx="150" cy="150" r="140" />
              <path d="M150 10V290M10 150H290M51 51 249 249M249 51 51 249" />
            </g>
            <g class="marks" aria-hidden="true">
              <text x="150" y="26">M</text>
              <text x="276" y="155">S</text>
              <text x="62" y="50">L</text>
              <text x="238" y="50">R</text>
            </g>
            <path class="trace" d={scope.path} data-space-trace />
          </svg>
          <div class="corr">
            <span class="caps">{t('home-space-correlation')}</span>
            <output data-space-correlation>{scope.correlation.toFixed(2)}</output>
            <div class="corr-bar" aria-hidden="true">
              <i style:left="{(scope.correlation + 1) * 50}%" data-space-needle></i>
            </div>
            <div class="corr-scale" aria-hidden="true"><span>-1</span><span>0</span><span>+1</span></div>
          </div>
        </div>
        <label class="row">
          <span>{t('home-space-crossfeed')}</span>
          <input type="range" min="0" max="100" value={CROSSFEED} data-space-crossfeed />
          <output>{CROSSFEED}%</output>
        </label>
        <label class="row">
          <span>{t('home-space-width')}</span>
          <input type="range" min="0" max="200" value={WIDTH} data-space-width />
          <output>{WIDTH}%</output>
        </label>
        <p class="hint">{t('home-space-hint')}</p>
      </div>
    </div>

    <!-- ── Crossfade ── -->
    <div class="slide tab-pane" id="audio-panel-fade" role="tabpanel" aria-labelledby="audio-fade">
      <div class="story">
        <h2>{t('home-fade.title')}</h2>
        <p>{t('home-fade.curve')}</p>
        <p>{t('home-fade.album')}</p>
      </div>

      <div class="desk" data-fade>
        <div class="cap"><span>{t('home-fade-tracks.out')}</span><span>{t('home-fade-tracks.in')}</span></div>
        <svg class="wave" viewBox="0 0 800 270" role="img" aria-label={t('home-fade-plot')}>
          <rect x={fade.x} y="0" width={fade.width} height="240" fill="currentColor" opacity=".12" data-fade-span />
          <path d="M400 0V244" class="grid" />
          <path d={fade.out} stroke="currentColor" stroke-width="3" data-fade-out />
          <path d={fade.in} stroke="var(--text-bright)" stroke-width="3" data-fade-in />
          <path d="M0 196H800M0 236H800" class="grid" />
          <path d={fade.gainOut} class="gain" stroke="currentColor" data-fade-gain-out />
          <path d={fade.gainIn} class="gain" stroke="var(--text-bright)" data-fade-gain-in />
          <text class="label" x="6" y="192">0 dB</text>
          <text class="label tick" x="400" y="188" data-fade-cross>-3 dB</text>
          {#each FADE_TICKS as s (s)}
            <path d="M{400 + s * FADE_SCALE} 240v8" class="grid" />
            <text class="label tick" x={400 + s * FADE_SCALE} y="266">{s > 0 ? '+' : ''}{s} s</text>
          {/each}
        </svg>
        <div class="picks" role="group" aria-label={t('home-fade-next')}>
          <span class="caps">{t('home-fade-next')}</span>
          <button type="button" aria-pressed="true" data-fade-next="other">{t('home-fade-next.other')}</button>
          <button type="button" aria-pressed="false" data-fade-next="same">{t('home-fade-next.same')}</button>
        </div>
        <div class="picks">
          <span class="caps">{t('home-fade-inside')}</span>
          <button
            type="button"
            aria-pressed="false"
            data-fade-inside
            data-on={t('home-fade-inside.on')}
            data-off={t('home-fade-inside.off')}
          >{t('home-fade-inside.off')}</button>
        </div>
        <label class="row">
          <span>{t('home-fade')}</span>
          <input type="range" min="0" max="12" step="0.5" value={FADE_SECONDS} data-fade-seconds />
          <output>{FADE_SECONDS.toFixed(1)} s</output>
        </label>
        <p class="hint" data-fade-note data-gapless={t('home-fade-gapless')} data-overlap={t('home-fade-overlap')}>{t('home-fade-overlap')} {FADE_SECONDS.toFixed(1)} s</p>
      </div>
    </div>

    <!-- ── ReplayGain ── -->
    <div class="slide tab-pane" id="audio-panel-gain" role="tabpanel" aria-labelledby="audio-gain">
      <div class="story">
        <h2>{t('home-gain.heading')}</h2>
        <p>{t('home-gain.body')}</p>
        <p>{t('home-gain.measured')}</p>
        <a class="onward plain" href={href('/replaygain')}>
          {t('home-sound-page')}
          <ArrowUpRight size={17} aria-hidden="true" />
        </a>
      </div>

      <div class="desk" data-gain data-mode="track" style:--target="{meter(REFERENCE_LUFS + PREAMP)}%">
        <div class="cap"><span>{t('home-gain-levels')}</span><span>LUFS</span></div>
        <div class="picks" role="group" aria-label={t('home-gain-mode')}>
          <span class="caps">{t('home-gain-mode')}</span>
          {#each ['off', 'track', 'album'] as const as mode (mode)}
            <button type="button" aria-pressed={mode === 'track'} data-gain-mode={mode}>{t(`home-gain-mode.${mode}`)}</button>
          {/each}
        </div>
        <div class="meters">
          {#each TRACKS as track, i (i)}
            {@const level = leveled(track, 'track', PREAMP)}
            <div data-gain-track data-lufs={track.lufs} data-peak={track.peak} data-album={track.album}>
              <span class="which">{i + 1}{#if track.album}<small>{t('home-gain-album')}</small>{/if}</span>
              <div class="scale" style:--measured="{meter(track.lufs)}%" style:--played="{meter(track.lufs + level.gain)}%" style:--peak="{meter(track.peak + level.gain)}%">
                <i></i>
                <b></b>
                <em></em>
              </div>
              <span class="value" class:capped={level.capped} data-gain-value>{signed(level.gain)} dB</span>
            </div>
          {/each}
          <div class="axis" aria-hidden="true">
            <span></span>
            <div>
              {#each METER_TICKS as db (db)}
                <span style:left="{meter(db)}%">{db}</span>
              {/each}
            </div>
            <span></span>
          </div>
        </div>
        <label class="row">
          <span>{t('home-gain-preamp')}</span>
          <input type="range" min="-15" max="15" step="0.5" value={PREAMP} data-gain-preamp />
          <output>{signed(PREAMP)} dB</output>
        </label>
        <p class="hint">{t('home-gain-hint', { album: String(ALBUM_LUFS), reference: String(REFERENCE_LUFS) })}</p>
      </div>
    </div>

    <!-- ── Output ── -->
    <div class="slide tab-pane" id="audio-panel-out" role="tabpanel" aria-labelledby="audio-out">
      <div class="story">
        <h2>{t('home-out.title')}</h2>
        <p>{t('home-out.body')}</p>
        <p>{t('home-out.status')}</p>
        <a class="onward plain" href={href('/replaygain')}>
          {t('home-sound-page')}
          <ArrowUpRight size={17} aria-hidden="true" />
        </a>
      </div>

      <div class="desk" data-out data-mode="shared" data-mixer={MIXER_RATE}>
        <div class="cap"><span>{t('home-out-path')}</span><span>Hz</span></div>
        <div class="picks" role="group" aria-label={t('home-out-file')}>
          <span class="caps">{t('home-out-file')}</span>
          {#each FILE_RATES as rate, i (rate)}
            <button type="button" aria-pressed={i === 1} data-out-file={rate}>{rate / 1000} kHz</button>
          {/each}
        </div>
        <div class="picks" role="group" aria-label={t('home-out-mode')}>
          <span class="caps">{t('home-out-mode')}</span>
          <button type="button" aria-pressed="true" data-out-mode="shared">{t('home-out-mode.shared')}</button>
          <button type="button" aria-pressed="false" data-out-mode="exclusive">{t('home-out-mode.exclusive')}</button>
        </div>
        <div class="picks" role="group" aria-label={t('home-out-rate')}>
          <span class="caps">{t('home-out-rate')}</span>
          <button type="button" aria-pressed="true" disabled data-out-rate="">{t('home-out-rate.follow')}</button>
          <button type="button" aria-pressed="false" disabled data-out-rate="48000">48 kHz</button>
        </div>

        <ol class="chain" aria-label={t('home-out-plot')}>
          <li>
            <span class="caps">{t('home-out-file')}</span>
            <strong data-out-file-rate>{FILE_RATES[1]}</strong>
          </li>
          <li class:on={output.resampling} data-out-resampler>
            <span class="caps">{t('home-out-node.resampler')}</span>
            <strong data-out-resample data-pass={t('home-out-pass')}>{output.resampling ? `${FILE_RATES[1]} > ${output.device}` : t('home-out-pass')}</strong>
          </li>
          <li class="on" data-out-mixer>
            <span class="caps">{t('home-out-node.mixer')}</span>
            <strong data-out-mixer-state data-in={t('home-out-mixer.in')} data-out={t('home-out-mixer.out')}>{t('home-out-mixer.in')}</strong>
          </li>
          <li>
            <span class="caps">{t('home-out-node.device')}</span>
            <strong data-out-device-rate>{output.device}</strong>
          </li>
        </ol>

        <div class="status" data-out-status data-warn={output.resampling}>
          <span class="caps">{t('home-out-example')}</span>
          <strong
            data-out-headline
            data-shared={t('home-out-mode.shared')}
            data-exclusive={t('home-out-mode.exclusive')}
          >{t('home-out-mode.shared')}, {output.device} Hz, 2 ch, f32</strong>
          <span
            data-out-line
            data-native={t('home-out-native', { rate: '@' })}
            data-resampled={t('home-out-resampled', { rate: '@' })}
          >{t('home-out-resampled', { rate: String(FILE_RATES[1]) })}</span>
        </div>
      </div>
    </div>

    <!-- ── A-B repeat ── -->
    <div class="slide tab-pane" id="audio-panel-ab" role="tabpanel" aria-labelledby="audio-ab">
      <div class="story">
        <h2>{t('home-ab.title')}</h2>
        <p>{t('home-ab.body')}</p>
        <p>{t('home-ab.keys')}</p>
      </div>

      <div class="desk" data-ab>
        <div class="cap"><span>{t('home-ab-track')} {Math.floor(TRACK_SECONDS / 60)}:{String(TRACK_SECONDS % 60).padStart(2, '0')}</span><span><kbd>L</kbd></span></div>
        <svg class="wave" viewBox="0 0 800 252" role="img" aria-label={t('home-ab-plot')}>
          <rect x={abX(A)} y="18" width={abX(B) - abX(A)} height="184" fill="currentColor" opacity=".14" data-ab-span />
          <path d={envelope(110, 80)} stroke="var(--text-faint)" stroke-width="2.5" />
          <path d="M{abX(B)} 26C{abX(B)} 4 {abX(A)} 4 {abX(A)} 22" class="return" data-ab-return />
          <path d="M{abX(A)} 18V202" class="marker" data-ab-a />
          <path d="M{abX(B)} 18V202" class="marker" data-ab-b />
          <text class="label" x={abX(A) - 6} y="222" text-anchor="end" data-ab-a-label>A</text>
          <text class="label" x={abX(B) + 6} y="222" data-ab-b-label>B</text>
          {#each AB_TICKS as s (s)}
            <text class="label" class:tick={s > 0} x={abX(s)} y="248">{s / 60}:00</text>
          {/each}
        </svg>
        <label class="row">
          <span>{t('home-ab-start')}</span>
          <input type="range" min="0" max={TRACK_SECONDS} step={AB_MIN} value={A} data-ab-start />
          <output>{clock(A)}</output>
        </label>
        <label class="row">
          <span>{t('home-ab-end')}</span>
          <input type="range" min="0" max={TRACK_SECONDS} step={AB_MIN} value={B} data-ab-end />
          <output>{clock(B)}</output>
        </label>
        <p class="hint"><span>{t('home-ab-loop')}</span> <output data-ab-length>{(B - A).toFixed(2)} s</output></p>
      </div>
    </div>
  </div>
</section>

<style>
  section {
    position: relative;
    overflow: hidden;
    padding: calc(clamp(62px, 6vw, 142px) + var(--blend, 0px)) var(--edge) calc(clamp(68px, 7vw, 162px) + var(--blend, 0px)) max(12vw, var(--edge));
    background: linear-gradient(115deg, var(--bg-tint), var(--bg-root));
    color: var(--text-bright);
  }

  .vertical {
    position: absolute;
    top: 50%;
    left: 1vw;
    color: var(--accent);
    translate: 0 -50%;
  }

  .slide {
    display: grid;
    grid-template-areas: 'desk story';
    grid-template-columns: minmax(0, 55fr) 37fr;
    align-items: center;
    gap: 8%;
    min-height: min(31vw, 580px);
  }

  .story {
    grid-area: story;
  }

  h2 {
    color: inherit;
    font: 720 min(3.7vw, 78px) / 1.03 var(--font-display);
    font-variation-settings: 'wdth' 82;
    letter-spacing: -0.055em;
    margin-left: -0.04em;
    text-wrap: balance;
  }

  /* Every tab's heading wraps to two lines at desktop widths, short or long,
     so switching tabs doesn't make the column jump. */
  .story h2 {
    max-width: 7.4em;
  }

  /* Cyrillic sets wider than Latin at the same size. Desktop only: this
     selector outranks the phone size further down. */
  @media (min-width: 851px) {
    .story h2:lang(ru),
    .story h2:lang(uk) {
      max-width: 10.4em;
      font-size: min(3.2vw, 68px);
    }
  }

  .story p {
    max-width: 41ch;
    margin: 1.15em 0;
    color: var(--text);
    font-size: clamp(17px, 1.23vw, 23px);
  }

  .desk {
    grid-area: desk;
    min-width: 0;
    color: var(--accent-text);
  }

  .caps {
    color: var(--text-dim);
  }

  output,
  kbd {
    font: 480 clamp(12px, 0.95vw, 17px) var(--font-mono);
    font-variant-numeric: tabular-nums;
  }

  kbd {
    padding: 0.1em 0.5em;
    border: 1px solid currentcolor;
    border-radius: 2px;
  }

  .hint {
    margin-top: 16px;
    color: var(--text);
    font-size: 14px;
  }

  .hint output {
    color: var(--accent-text);
  }

  /* SVG furniture shared by the drawings. */
  svg .grid {
    fill: none;
    stroke: var(--border);
    stroke-width: 1;
  }

  svg .label {
    fill: var(--text-dim);
    font: 500 15px var(--font-mono);
  }

  svg .tick {
    text-anchor: middle;
  }

  /* ── Buttons that pick one of several ── */

  .controls,
  .controls div,
  .picks {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
  }

  .controls {
    justify-content: space-between;
    margin-bottom: 21px;
    padding-bottom: 12px;
    border-bottom: 1px solid var(--border);
  }

  .picks {
    gap: 4px;
    margin-top: 12px;
  }

  .picks .caps {
    min-width: 9.5em;
    margin-right: 8px;
  }

  .controls button,
  .picks button {
    padding: 0.5em 0.8em;
    border: 1px solid var(--border);
    border-radius: 2px;
    background: none;
    color: var(--text-bright);
    font: 540 clamp(13px, 0.95vw, 16px) var(--font-sans);
    cursor: pointer;
  }

  .controls button {
    border-color: transparent;
  }

  .controls button:hover,
  .picks button:hover {
    background: var(--bg-soft);
  }

  .controls button[aria-pressed='true'],
  .picks button[aria-pressed='true'] {
    border-color: var(--accent);
    background: var(--accent);
    color: var(--text-on-accent);
  }

  .picks button:disabled {
    opacity: 0.4;
    cursor: not-allowed;
  }

  :global(html:not(.js)) .picks,
  :global(html:not(.js)) .controls div {
    display: none;
  }

  /* ── Equalizer ── */

  .plot {
    position: relative;
  }

  /* Holds the drawing between the value row and the frequency row. */
  .field {
    position: absolute;
    inset: 2rem 0;
    pointer-events: none;
  }

  .field svg {
    display: block;
    width: 100%;
    height: 100%;
    max-width: none;
    overflow: hidden;
  }

  .spectrum {
    fill: none;
    stroke: var(--text-faint);
    stroke-width: 6;
    opacity: 0.3;
  }

  .field .zero {
    stroke: currentcolor;
    stroke-dasharray: 3 6;
    opacity: 0.7;
  }

  .ticks span {
    position: absolute;
    right: 100%;
    margin-right: 6px;
    color: var(--text-faint);
    font: 500 10px var(--font-mono);
    translate: 0 -50%;
  }

  .faders {
    position: relative;
    display: grid;
    grid-template-columns: repeat(10, minmax(0, 1fr));
  }

  .faders label {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 12px;
    font: 500 clamp(9px, 0.84vw, 15px) var(--font-mono);
  }

  .faders span {
    white-space: nowrap;
  }

  .faders span:last-child {
    color: var(--text);
  }

  .faders input {
    appearance: none;
    writing-mode: vertical-lr;
    direction: rtl;
    width: 100%;
    height: clamp(162px, 16vw, 320px);
    margin: 0;
    background: linear-gradient(var(--border), var(--border)) center / 2px 100% no-repeat;
    cursor: ns-resize;
    touch-action: none;
  }

  .faders input::-webkit-slider-thumb {
    appearance: none;
    width: clamp(18px, 2vw, 34px);
    height: 12px;
    border-radius: 2px;
    background: var(--text-bright);
    box-shadow: 0 2px 5px #0004;
  }

  .faders input::-moz-range-thumb {
    width: clamp(18px, 2vw, 34px);
    height: 12px;
    border: none;
    border-radius: 2px;
    background: var(--text-bright);
  }

  .faders input::-moz-range-track {
    background: none;
  }

  .faders input:hover::-webkit-slider-thumb {
    background: var(--accent);
  }

  .faders input:hover::-moz-range-thumb {
    background: var(--accent);
  }

  /* ── Rows of readouts and sliders ── */

  .cap,
  .row,
  .meters > div {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 1.2em;
  }

  .cap,
  .meters {
    font: 480 clamp(11px, 0.9vw, 16px) var(--font-mono);
  }

  .cap {
    padding: 13px 0;
    border-bottom: 1px solid var(--border);
  }

  .cap span:first-child {
    color: var(--text-dim);
    text-transform: uppercase;
    letter-spacing: 0.06em;
  }

  .row {
    margin-top: 10px;
    color: var(--text-bright);
    font-size: 15px;
  }

  .row > span {
    flex: none;
    min-width: 7em;
  }

  .row input {
    flex: 1;
    min-width: 0;
    height: 34px;
    accent-color: var(--accent-text);
  }

  .row output {
    flex: none;
    min-width: 6ch;
    color: var(--accent-text);
    text-align: right;
  }

  .wave {
    display: block;
    width: 100%;
    margin-block: 1.4em 0.6em;
  }

  /* ── Spatial ── */

  .scope-row {
    display: grid;
    grid-template-columns: minmax(0, 1fr) minmax(0, 0.8fr);
    align-items: center;
    gap: 6%;
    margin-block: 1.2em;
  }

  .scope {
    width: 100%;
    max-width: 380px;
  }

  .scope .marks text {
    fill: var(--text-dim);
    font: 600 14px var(--font-mono);
    text-anchor: middle;
  }

  .trace {
    fill: none;
    stroke: currentcolor;
    stroke-width: 1.2;
    opacity: 0.85;
  }

  .corr {
    display: grid;
    gap: 10px;
  }

  .corr output {
    color: var(--text-bright);
    font: 650 clamp(32px, 3.2vw, 60px) / 1 var(--font-display);
  }

  .corr-bar {
    position: relative;
    height: 10px;
    background: linear-gradient(90deg, transparent calc(50% - 0.5px), var(--border) 0 calc(50% + 0.5px), transparent 0), var(--bg-soft);
  }

  .corr-bar i {
    position: absolute;
    top: -4px;
    bottom: -4px;
    width: 3px;
    background: var(--accent-text);
    translate: -50% 0;
    transition: left 0.2s;
  }

  .corr-scale {
    display: flex;
    justify-content: space-between;
    color: var(--text-faint);
    font: 500 11px var(--font-mono);
  }

  /* ── Crossfade ── */

  .gain {
    fill: none;
    stroke-width: 2;
  }

  /* ── ReplayGain ── */

  .meters {
    position: relative;
    margin: 1.4em 0 0.6em;
  }

  .meters > div {
    padding: 0.9em 0;
  }

  .which {
    width: 6ch;
    color: var(--text-bright);
  }

  .which small {
    display: block;
    color: var(--text-faint);
    font-size: 10px;
    text-transform: uppercase;
    letter-spacing: 0.05em;
  }

  .value {
    width: 9ch;
    text-align: right;
  }

  .value.capped {
    color: var(--text-bright);
    text-decoration: underline dotted;
    text-underline-offset: 3px;
  }

  .scale {
    position: relative;
    flex: 1;
    height: 1.4em;
    background: var(--bg-soft);
  }

  /* The faint bar is the measured loudness, the solid one what plays, the
     tick its peak after the gain. */
  .scale i,
  .scale b {
    position: absolute;
    inset: 0 auto 0 0;
    background: var(--accent-text);
    transition: width 0.4s;
  }

  .scale i {
    width: var(--measured);
    opacity: 0.22;
  }

  .scale b {
    width: var(--played);
    opacity: 0.85;
  }

  .scale em {
    position: absolute;
    top: -3px;
    bottom: -3px;
    left: var(--peak);
    width: 2px;
    background: var(--text-bright);
    transition: left 0.4s;
  }

  /* The target line runs down through every meter. */
  .meters::before {
    content: '';
    position: absolute;
    top: 0;
    bottom: 1.6em;
    left: calc(6ch + 1.2em + (100% - 6ch - 9ch - 2.4em) * var(--target) / 100%);
    border-left: 1px dashed var(--text-bright);
    opacity: 0.6;
    transition: left 0.4s;
  }

  :global([data-mode='off']) .meters::before {
    opacity: 0;
  }

  .meters .axis {
    padding: 0.2em 0 0;
  }

  .axis > span:first-child {
    width: 6ch;
  }

  .axis > span:last-child {
    width: 9ch;
  }

  .axis div {
    position: relative;
    flex: 1;
    height: 1.2em;
    color: var(--text-faint);
    font-size: 10px;
  }

  .axis div span {
    position: absolute;
    translate: -50% 0;
  }

  /* ── Output ── */

  .chain {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    margin: 1.6em 0 1.2em;
    padding: 0;
    list-style: none;
  }

  .chain li {
    position: relative;
    display: grid;
    gap: 6px;
    padding: 14px 12px;
    border: 1px solid var(--border);
    border-right: 0;
    opacity: 0.45;
    transition: opacity 0.3s;
  }

  .chain li:first-child,
  .chain li:last-child,
  .chain li.on {
    opacity: 1;
  }

  .chain li:last-child {
    border-right: 1px solid var(--border);
    background: var(--accent);
    color: var(--text-on-accent);
  }

  .chain li:last-child .caps {
    color: inherit;
  }

  .chain .caps {
    font-size: 10px;
  }

  .chain strong {
    overflow-wrap: anywhere;
    font: 600 clamp(13px, 1.05vw, 19px) var(--font-mono);
  }

  .status {
    display: grid;
    gap: 6px;
    padding: 14px 16px;
    border-left: 4px solid var(--accent-text);
    background: var(--bg-soft);
    color: var(--text-bright);
    font: 480 clamp(12px, 0.9vw, 16px) var(--font-mono);
  }

  .status[data-warn='true'] {
    border-left-style: dashed;
  }

  .status > span:last-child {
    color: var(--text);
  }

  /* ── A-B repeat ── */

  .marker {
    stroke: var(--text-bright);
    stroke-width: 2.5;
  }

  .return {
    fill: none;
    stroke: currentcolor;
    stroke-width: 2;
    stroke-dasharray: 5 4;
  }

  @media (max-width: 850px) {
    section {
      padding: calc(50px + var(--blend, 0px)) var(--edge);
    }

    /* The tab row names the section here. */
    .vertical {
      display: none;
    }

    h2 {
      font-size: min(9vw, 60px);
    }

    .tab-row {
      margin-bottom: 30px;
    }

    .tab-row button {
      font-size: clamp(15px, 4vw, 20px);
    }

    .slide {
      grid-template-areas: 'story' 'desk';
      grid-template-columns: 100%;
      align-items: start;
      gap: 34px;
    }

    .ticks span {
      right: auto;
      left: 2px;
      margin: 0;
    }
  }

  @media (max-width: 520px) {
    .chain {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .chain li:nth-child(2) {
      border-right: 1px solid var(--border);
    }

    .chain li:nth-child(n + 3) {
      border-top: 0;
    }

    .picks .caps {
      flex-basis: 100%;
    }

    .scope-row {
      grid-template-columns: minmax(0, 1fr);
    }

    .scope {
      justify-self: center;
      max-width: 260px;
    }
  }

  @media (max-width: 395px) {
    .controls .caps {
      font-size: 9px;
    }

    .controls button {
      padding-inline: 0.5em;
    }

    .faders label {
      font-size: 8px;
      letter-spacing: -0.07em;
    }
  }
</style>
