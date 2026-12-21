// The Sound section's six demonstrations. Each starts from the drawing the
// server rendered and redraws it as its controls move.

import type { GainMode, OutputMode } from '../lib/sound'
import { crossfade, responsePath, spectrumPath } from '../lib/eq'
import { AB_MIN, clock, leveled, meter, negotiate, REFERENCE_LUFS, signed, spatial, TRACK_SECONDS } from '../lib/sound'
import { still, whileActive } from './active'

/** Marks one button of a group pressed and the rest not. */
function press(buttons: HTMLButtonElement[], on: HTMLButtonElement): void {
  for (const button of buttons)
    button.setAttribute('aria-pressed', String(button === on))
}

// ── Equalizer ──

function wireEqualizer(): void {
  const desk = document.querySelector<HTMLElement>('[data-eq]')
  if (!desk)
    return

  const bands = [...desk.querySelectorAll<HTMLInputElement>('[data-eq-band]')]
  const values = [...desk.querySelectorAll<HTMLElement>('[data-eq-value]')]
  const presets = [...desk.querySelectorAll<HTMLButtonElement>('[data-eq-preset]')]
  const line = desk.querySelector('[data-eq-line]')
  const area = desk.querySelector('[data-eq-area]')
  const spectrum = desk.querySelector('[data-eq-spectrum]')
  const gains = (): number[] => bands.map(band => Number(band.value))

  // The backdrop drifts while the panel is shown, on screen and the page is
  // visible, about 20 times a second. Reduced motion keeps the still drawing.
  let moving = false
  let frameId = 0
  let last = 0

  function draw(): void {
    const now = gains()
    const path = responsePath(now)
    line?.setAttribute('d', path)
    area?.setAttribute('d', `${path} L800 240 H0Z`)
    spectrum?.setAttribute('d', spectrumPath(now, moving ? performance.now() / 1000 : 0))

    now.forEach((gain, i) => {
      values[i].textContent = `${gain > 0 ? '+' : ''}${gain}`
      bands[i].setAttribute('aria-valuetext', `${gain} dB`)
    })

    const key = now.join(' ')
    for (const preset of presets)
      preset.setAttribute('aria-pressed', String(preset.dataset.eqPreset === key))
  }

  for (const band of bands)
    band.addEventListener('input', draw)

  for (const preset of presets) {
    preset.addEventListener('click', () => {
      const next = (preset.dataset.eqPreset ?? '').split(' ')
      bands.forEach((band, i) => band.value = next[i] ?? '0')
      draw()
    })
  }

  function frame(time: number): void {
    if (time - last > 50) {
      last = time
      spectrum?.setAttribute('d', spectrumPath(gains(), time / 1000))
    }
    frameId = requestAnimationFrame(frame)
  }

  const sight = whileActive(desk, update)

  function update(): void {
    const want = sight.active && !still.matches
    if (want === moving)
      return

    moving = want
    if (moving)
      frameId = requestAnimationFrame(frame)
    else
      cancelAnimationFrame(frameId)
  }

  // Reduced motion gets the backdrop a still visit starts with, wherever
  // the drift had got to.
  still.addEventListener('change', () => {
    update()
    if (still.matches)
      spectrum?.setAttribute('d', spectrumPath(gains(), 0))
  })

  // A reload can restore slider positions the server never drew.
  draw()
}

// ── Spatial ──

function wireSpatial(): void {
  const desk = document.querySelector<HTMLElement>('[data-space]')
  const crossfeed = desk?.querySelector<HTMLInputElement>('[data-space-crossfeed]')
  const width = desk?.querySelector<HTMLInputElement>('[data-space-width]')
  if (!desk || !crossfeed || !width)
    return

  const trace = desk.querySelector('[data-space-trace]')
  const correlation = desk.querySelector('[data-space-correlation]')
  const needle = desk.querySelector<HTMLElement>('[data-space-needle]')

  function draw(): void {
    const result = spatial(Number(crossfeed!.value) / 100, Number(width!.value) / 100)
    trace?.setAttribute('d', result.path)

    if (correlation)
      correlation.textContent = result.correlation.toFixed(2)
    if (needle)
      needle.style.left = `${(result.correlation + 1) * 50}%`

    for (const input of [crossfeed!, width!]) {
      const output = input.parentElement?.querySelector('output')
      if (output)
        output.textContent = `${input.value}%`
      input.setAttribute('aria-valuetext', `${input.value}%`)
    }
  }

  crossfeed.addEventListener('input', draw)
  width.addEventListener('input', draw)
  draw()
}

// ── Crossfade ──

function wireCrossfade(): void {
  const desk = document.querySelector<HTMLElement>('[data-fade]')
  const slider = desk?.querySelector<HTMLInputElement>('[data-fade-seconds]')
  if (!desk || !slider)
    return

  const output = slider.parentElement?.querySelector('output')
  const next = [...desk.querySelectorAll<HTMLButtonElement>('[data-fade-next]')]
  const inside = desk.querySelector<HTMLButtonElement>('[data-fade-inside]')
  const note = desk.querySelector<HTMLElement>('[data-fade-note]')
  const cross = desk.querySelector('[data-fade-cross]')
  const set = (selector: string, value: string): void => desk.querySelector(selector)?.setAttribute('d', value)

  let same = false
  let fadeInside = false

  function draw(): void {
    const seconds = Number(slider!.value)

    // rox leaves an album's own joins alone unless Fade Inside Albums is on.
    const overlap = same && !fadeInside ? 0 : seconds
    const shape = crossfade(overlap)

    set('[data-fade-out]', shape.out)
    set('[data-fade-in]', shape.in)
    set('[data-fade-gain-out]', shape.gainOut)
    set('[data-fade-gain-in]', shape.gainIn)

    const span = desk!.querySelector('[data-fade-span]')
    span?.setAttribute('x', String(shape.x))
    span?.setAttribute('width', String(shape.width))
    cross?.setAttribute('opacity', overlap ? '1' : '0')

    if (output)
      output.textContent = `${seconds.toFixed(1)} s`
    slider!.setAttribute('aria-valuetext', `${seconds.toFixed(1)} s`)

    if (note)
      note.textContent = overlap ? `${note.dataset.overlap} ${overlap.toFixed(1)} s` : note.dataset.gapless ?? ''
  }

  for (const button of next) {
    button.addEventListener('click', () => {
      same = button.dataset.fadeNext === 'same'
      press(next, button)
      draw()
    })
  }

  inside?.addEventListener('click', () => {
    fadeInside = !fadeInside
    inside.setAttribute('aria-pressed', String(fadeInside))
    inside.textContent = (fadeInside ? inside.dataset.on : inside.dataset.off) ?? ''
    draw()
  })

  slider.addEventListener('input', draw)
  draw()
}

// ── ReplayGain ──

function wireReplayGain(): void {
  const desk = document.querySelector<HTMLElement>('[data-gain]')
  const preamp = desk?.querySelector<HTMLInputElement>('[data-gain-preamp]')
  if (!desk || !preamp)
    return

  const modes = [...desk.querySelectorAll<HTMLButtonElement>('[data-gain-mode]')]
  const rows = [...desk.querySelectorAll<HTMLElement>('[data-gain-track]')]
  const output = preamp.parentElement?.querySelector('output')
  let mode: GainMode = 'track'

  function draw(): void {
    const db = Number(preamp!.value)

    // rox hides Preamp while Level By is off. Here it stays put, greyed out.
    preamp!.disabled = mode === 'off'
    desk!.dataset.mode = mode
    desk!.style.setProperty('--target', `${meter(REFERENCE_LUFS + db)}%`)

    if (output)
      output.textContent = `${signed(db)} dB`
    preamp!.setAttribute('aria-valuetext', `${signed(db)} dB`)

    for (const row of rows) {
      const track = { lufs: Number(row.dataset.lufs), peak: Number(row.dataset.peak), album: row.dataset.album === 'true' }
      const level = leveled(track, mode, db)
      const scale = row.querySelector<HTMLElement>('.scale')
      scale?.style.setProperty('--played', `${meter(track.lufs + level.gain)}%`)
      scale?.style.setProperty('--peak', `${meter(track.peak + level.gain)}%`)

      const value = row.querySelector<HTMLElement>('[data-gain-value]')
      if (value) {
        value.textContent = `${signed(level.gain)} dB`
        value.classList.toggle('capped', level.capped)
      }
    }
  }

  for (const button of modes) {
    button.addEventListener('click', () => {
      mode = button.dataset.gainMode as GainMode
      press(modes, button)
      draw()
    })
  }

  preamp.addEventListener('input', draw)
  draw()
}

// ── Output ──

function wireOutput(): void {
  const desk = document.querySelector<HTMLElement>('[data-out]')
  if (!desk)
    return

  const files = [...desk.querySelectorAll<HTMLButtonElement>('[data-out-file]')]
  const modes = [...desk.querySelectorAll<HTMLButtonElement>('[data-out-mode]')]
  const rates = [...desk.querySelectorAll<HTMLButtonElement>('[data-out-rate]')]
  const find = <T extends HTMLElement = HTMLElement>(selector: string): T | null => desk.querySelector<T>(selector)

  let file = 96000
  let mode: OutputMode = 'shared'
  let pinned: number | null = null

  function draw(): void {
    const { device, resampling } = negotiate(file, mode, pinned)
    const exclusive = mode === 'exclusive'

    for (const button of rates)
      button.disabled = !exclusive

    find('[data-out-file-rate]')!.textContent = String(file)
    find('[data-out-device-rate]')!.textContent = String(device)

    const resample = find('[data-out-resample]')!
    resample.textContent = resampling ? `${file} > ${device}` : resample.dataset.pass ?? ''
    find('[data-out-resampler]')!.classList.toggle('on', resampling)

    const mixer = find('[data-out-mixer-state]')!
    mixer.textContent = (exclusive ? mixer.dataset.out : mixer.dataset.in) ?? ''
    find('[data-out-mixer]')!.classList.toggle('on', !exclusive)

    // The same two lines rox's output status shows. The formats are examples.
    const headline = find('[data-out-headline]')!
    headline.textContent = `${exclusive ? headline.dataset.exclusive : headline.dataset.shared}, ${device} Hz, 2 ch, ${exclusive ? 's32' : 'f32'}`

    const line = find('[data-out-line]')!
    line.textContent = (resampling ? line.dataset.resampled : line.dataset.native)?.replace('@', String(file)) ?? ''
    find('[data-out-status]')!.dataset.warn = String(resampling)
  }

  for (const button of files) {
    button.addEventListener('click', () => {
      file = Number(button.dataset.outFile)
      press(files, button)
      draw()
    })
  }

  for (const button of modes) {
    button.addEventListener('click', () => {
      mode = button.dataset.outMode as OutputMode
      press(modes, button)
      draw()
    })
  }

  for (const button of rates) {
    button.addEventListener('click', () => {
      pinned = button.dataset.outRate ? Number(button.dataset.outRate) : null
      press(rates, button)
      draw()
    })
  }

  draw()
}

// ── A-B repeat ──

function wireAbRepeat(): void {
  const desk = document.querySelector<HTMLElement>('[data-ab]')
  const start = desk?.querySelector<HTMLInputElement>('[data-ab-start]')
  const end = desk?.querySelector<HTMLInputElement>('[data-ab-end]')
  if (!desk || !start || !end)
    return

  const x = (seconds: number): number => seconds / TRACK_SECONDS * 800
  const length = desk.querySelector('[data-ab-length]')

  function draw(moved: HTMLInputElement | null): void {
    let a = Number(start!.value)
    let b = Number(end!.value)

    // B has to land at least AB_MIN after A. The handle that moved pushes the other.
    if (b - a < AB_MIN) {
      if (moved === end) {
        a = Math.max(0, b - AB_MIN)
        b = a + AB_MIN
      }
      else {
        b = Math.min(TRACK_SECONDS, a + AB_MIN)
        a = b - AB_MIN
      }
      start!.value = String(a)
      end!.value = String(b)
    }

    const ax = x(a)
    const bx = x(b)
    desk!.querySelector('[data-ab-span]')?.setAttribute('x', String(ax))
    desk!.querySelector('[data-ab-span]')?.setAttribute('width', String(bx - ax))
    desk!.querySelector('[data-ab-a]')?.setAttribute('d', `M${ax} 18V202`)
    desk!.querySelector('[data-ab-b]')?.setAttribute('d', `M${bx} 18V202`)
    desk!.querySelector('[data-ab-a-label]')?.setAttribute('x', String(ax - 6))
    desk!.querySelector('[data-ab-b-label]')?.setAttribute('x', String(bx + 6))
    desk!.querySelector('[data-ab-return]')?.setAttribute('d', `M${bx} 26C${bx} 4 ${ax} 4 ${ax} 22`)

    for (const [input, seconds] of [[start!, a], [end!, b]] as const) {
      const output = input.parentElement?.querySelector('output')
      if (output)
        output.textContent = clock(seconds)
      input.setAttribute('aria-valuetext', clock(seconds))
    }

    if (length)
      length.textContent = `${(b - a).toFixed(2)} s`
  }

  start.addEventListener('input', () => draw(start))
  end.addEventListener('input', () => draw(end))
  draw(null)
}

export function wireSound(): void {
  wireEqualizer()
  wireSpatial()
  wireCrossfade()
  wireReplayGain()
  wireOutput()
  wireAbRepeat()
}
