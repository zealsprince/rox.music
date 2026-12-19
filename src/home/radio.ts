// ── The Radio tab's tape ──

// A station arrives at the right, rox holds fifteen minutes of it, and the
// playhead can stand anywhere inside. Every song that arrives whole drops out
// as a file while Song Capture is on. The server renders the first frame,
// and this takes over from it in a canvas.
//
// It runs only while the tab is showing, the figure is on screen and the page
// is visible. Under reduced motion the station holds still, and the controls
// still move the playhead.

import type { Song } from '../lib/radio'
import { BARS, BUFFER_SECS, clock, kept, MID, opening, picture, place, PLATE, REACH, SPEED, START_SECS } from '../lib/radio'

const MAX_DPR = 2

// How close, in pixels, a drag has to come to a song mark to land on it.
const SNAP_PX = 12

// The cards the shelf keeps. Older ones fall off its end.
const SHELF = 8

interface Ink {
  span: string
  spanOn: string
  ahead: string
  behind: string
  mark: string
  lead: string
}

interface Labels {
  live: string
  play: string
  pause: string
  on: string
  off: string
}

// A colour as the page resolves it, so tokens built from color-mix() come
// back as something a canvas can paint with.
function resolve(host: HTMLElement, css: string): string {
  const probe = document.createElement('i')
  probe.style.color = css
  probe.style.display = 'none'
  host.append(probe)
  const color = getComputedStyle(probe).color
  probe.remove()
  return color
}

export function wireRadio(): void {
  const figure = document.querySelector<HTMLElement>('[data-radio]')
  const tape = figure?.querySelector<HTMLElement>('[data-radio-tape]')
  const head = figure?.querySelector<HTMLElement>('[data-radio-head]')
  const pane = figure?.closest<HTMLElement>('.tab-pane')
  if (!figure || !tape || !head)
    return

  const $ = <T extends HTMLElement>(name: string): T => figure.querySelector<T>(`[data-radio-${name}]`)!
  const pill = $('pill')
  const hover = $('hover')
  const live = $('live')
  const lengths = $('lengths')
  const play = $<HTMLButtonElement>('play')
  const jump = $<HTMLButtonElement>('jump')
  const capture = $<HTMLButtonElement>('capture')
  const captureState = $('capture-state')
  const files = $<HTMLOListElement>('files')
  const model = files.querySelector<HTMLElement>('li')
  const labels: Labels = JSON.parse(figure.dataset.labels ?? '{}')
  const still = matchMedia('(prefers-reduced-motion: reduce)')

  // ── The station ──

  const { station, head: firstHead } = opening()
  let t = START_SECS
  let at = firstHead
  let playing = true
  let capturing = true

  const oldest = (): number => Math.max(0, t - BUFFER_SECS)

  function seekTo(time: number): void {
    at = Math.min(Math.max(time, oldest()), t)
    draw()
  }

  // ── Drawing ──

  const canvas = document.createElement('canvas')
  canvas.setAttribute('aria-hidden', 'true')
  const ctx = canvas.getContext('2d')
  let W = 0
  let H = 0
  let dpr = 1
  let liveWidth = 0
  let digit = 8
  let ink: Ink = { span: '#222', spanOn: '#333', ahead: '#fff', behind: '#888', mark: '#fff', lead: '#888' }

  function readInk(): void {
    ink = {
      span: resolve(figure!, 'color-mix(in srgb, var(--text-bright) 6%, transparent)'),
      spanOn: resolve(figure!, 'color-mix(in srgb, var(--accent) 16%, transparent)'),
      ahead: resolve(figure!, 'var(--accent-text)'),
      behind: resolve(figure!, 'color-mix(in srgb, var(--text-muted) 55%, transparent)'),
      mark: resolve(figure!, 'var(--text-bright)'),
      lead: resolve(figure!, 'var(--text-faint)'),
    }
  }

  function resize(): void {
    const box = tape!.getBoundingClientRect()
    dpr = Math.min(window.devicePixelRatio || 1, MAX_DPR)
    W = box.width
    H = box.height
    canvas.width = Math.round(W * dpr)
    canvas.height = Math.round(H * dpr)

    // Read here, once, so draw() never asks for layout mid-frame.
    liveWidth = live.offsetWidth
    digit = Number.parseFloat(getComputedStyle(lengths).fontSize) * 0.62
  }

  let lastClock = ''

  function draw(): void {
    if (!ctx || W === 0)
      return

    const now = picture(station, t, at)
    const slot = W / BARS
    const wide = Math.max(1, slot * 0.56)
    const mid = H * MID

    ctx.setTransform(dpr, 0, 0, dpr, 0, 0)
    ctx.clearRect(0, 0, W, H)

    // The stretch the buffer hasn't filled yet, dashed as rox draws it.
    if (now.lead > 0) {
      ctx.strokeStyle = ink.lead
      ctx.lineWidth = 1.5
      ctx.setLineDash([5, 5])
      ctx.beginPath()
      ctx.moveTo(0, mid)
      ctx.lineTo(now.lead * W, mid)
      ctx.stroke()
      ctx.setLineDash([])
    }

    // Each song sits on a plate of its own, so the boundaries read as gaps.
    for (const on of [false, true]) {
      ctx.fillStyle = on ? ink.spanOn : ink.span
      ctx.beginPath()
      for (const span of now.spans) {
        if (span.on === on && span.x1 - span.x0 > 0.004)
          ctx.roundRect(span.x0 * W + 2, H * PLATE, (span.x1 - span.x0) * W - 4, H * (1 - PLATE), 10)
      }
      ctx.fill()
    }

    for (const ahead of [false, true]) {
      ctx.fillStyle = ahead ? ink.ahead : ink.behind
      ctx.beginPath()
      for (const bar of now.bars) {
        if (bar.ahead !== ahead)
          continue

        const h = bar.h * H * REACH
        ctx.roundRect(bar.x * W + (slot - wide) / 2, mid - h / 2, wide, h, Math.min(wide / 2, 3))
      }
      ctx.fill()
    }

    ctx.strokeStyle = ink.mark
    ctx.lineWidth = 2
    ctx.beginPath()
    for (const mark of now.marks) {
      ctx.moveTo(mark.x * W, 0)
      ctx.lineTo(mark.x * W, H * PLATE - 4)
    }
    ctx.stroke()

    // Everything in the DOM moves by percentages, so nothing waits on layout.
    head!.style.left = `${now.head * 100}%`
    pill.style.translate = `${-now.head * 100}% 0`

    // Rounded first: t and the playhead move by the same float steps, and
    // their difference shouldn't flicker across a whole second.
    const behind = Math.round((t - at) * 100) / 100
    const text = behind > 0 ? `-${clock(behind)}` : labels.live
    if (text !== lastClock) {
      lastClock = text
      pill.textContent = text
      pill.hidden = behind <= 0
      head!.setAttribute('aria-valuenow', String(-Math.floor(behind)))
      head!.setAttribute('aria-valuetext', text)
      live.classList.toggle('behind', behind > 0)
      jump.disabled = behind <= 0
    }

    const spans = [...lengths.children] as HTMLElement[]
    now.lengths.forEach((length, i) => {
      let span = spans[i]
      if (!span) {
        span = document.createElement('span')
        span.className = spans[0]?.className ?? ''
        lengths.append(span)
        spans.push(span)
      }
      // A length that would run into LIVE under the edge waits until it has
      // moved clear.
      span.hidden = length.x * W + length.text.length * digit / 2 > W - liveWidth - 10
      span.style.left = `${length.x * 100}%`
      if (span.textContent !== length.text)
        span.textContent = length.text
    })
    for (const span of spans.slice(now.lengths.length))
      span.hidden = true
  }

  // ── Capture ──

  // A song that has arrived whole lifts out of the tape and lands on the shelf
  // as a file. rox writes it as soon as the next title comes in, wherever the
  // playhead is.
  function drop(song: Song): void {
    if (!model)
      return

    const card = model.cloneNode(true) as HTMLElement
    card.style.setProperty('--turn', `${song.seed % 360}deg`)
    card.querySelector('[class*="dur"]')!.textContent = clock(song.len)

    const before = new Map([...files.children].map(el => [el, el.getBoundingClientRect().left]))
    files.prepend(card)
    while (files.children.length > SHELF)
      files.lastElementChild!.remove()

    if (still.matches)
      return

    // The cards already there slide over to make room.
    for (const [el, left] of before) {
      if (!el.isConnected)
        continue

      const dx = left - el.getBoundingClientRect().left
      if (dx)
        (el as HTMLElement).animate([{ transform: `translateX(${dx}px)` }, { transform: 'none' }], { duration: 600, easing: 'cubic-bezier(.3,.7,.2,1)' })
    }

    const frame = figure!.getBoundingClientRect()
    const box = tape!.getBoundingClientRect()
    const to = card.getBoundingClientRect()
    const x0 = Math.max(0, place(t, song.start)) * box.width
    const x1 = Math.min(1, place(t, song.start + song.len)) * box.width

    const ghost = document.createElement('div')
    ghost.className = 'radio-ghost'
    Object.assign(ghost.style, {
      left: `${box.left - frame.left + x0}px`,
      top: `${box.top - frame.top + box.height * PLATE}px`,
      width: `${Math.max(1, x1 - x0)}px`,
      height: `${box.height * (1 - PLATE)}px`,
    })
    figure!.append(ghost)

    const sx = to.width / Math.max(1, x1 - x0)
    const sy = to.height / (box.height * (1 - PLATE))
    const dx = to.left - (box.left + x0)
    const dy = to.top - (box.top + box.height * PLATE)
    ghost.animate([
      { transform: 'none', opacity: 0.55 },
      { transform: `translate(${dx}px, ${dy}px) scale(${sx}, ${sy})`, opacity: 0.9 },
    ], { duration: 800, easing: 'cubic-bezier(.5,0,.2,1)' }).finished.then(() => {
      ghost.remove()
      card.animate([{ opacity: 0.2 }, { opacity: 1 }], { duration: 250 })
    }, () => ghost.remove())
    card.animate([{ opacity: 0 }, { opacity: 0 }], { duration: 800 })
  }

  // ── Time ──

  let frame = 0
  let last = 0
  let shown = !pane || pane.classList.contains('current')
  let inView = false
  let started = false

  function tick(now: number): void {
    frame = 0
    const dt = Math.min((now - (last || now)) / 1000, 0.05) * SPEED
    last = now

    const before = t
    t += dt
    station.reach(t)

    // The station keeps arriving through a pause, so a paused playhead falls
    // behind. Past the oldest second held, rox snaps it to that second.
    if (playing)
      at = Math.min(at + dt, t)
    at = Math.max(at, oldest())

    if (capturing) {
      for (const song of station.songs) {
        const end = song.start + song.len
        if (end > before && end <= t && kept(song))
          drop(song)
      }
    }

    draw()
    schedule()
  }

  const running = (): boolean => started && shown && inView && !document.hidden && !still.matches

  function schedule(): void {
    if (!frame && running())
      frame = requestAnimationFrame(tick)
  }

  function update(): void {
    figure!.classList.toggle('live', running())
    if (running()) {
      schedule()
      return
    }

    if (frame)
      cancelAnimationFrame(frame)
    frame = 0
    last = 0
  }

  function start(): void {
    if (!ctx)
      return

    started = true
    // The server's guess at which lengths crowd LIVE gives way to draw()'s.
    for (const span of lengths.children)
      span.classList.remove('late')

    tape!.prepend(canvas)
    readInk()
    resize()
    draw()
    tape!.classList.add('drawn')
  }

  function wake(): void {
    if (!started && shown && inView)
      start()
    update()
  }

  // ── Controls ──

  for (const button of [play, jump, capture])
    button.disabled = false
  jump.disabled = t - at <= 0
  head.tabIndex = 0

  play.addEventListener('click', () => {
    playing = !playing
    play.classList.toggle('paused', !playing)
    play.setAttribute('aria-label', playing ? labels.pause : labels.play)
  })

  jump.addEventListener('click', () => {
    seekTo(t)
    head.focus()
  })

  capture.addEventListener('click', () => {
    capturing = !capturing
    capture.setAttribute('aria-checked', String(capturing))
    captureState.textContent = capturing ? labels.on : labels.off
  })

  // Where a pointer sits in the stream, landing on a song mark when it's close,
  // the way a click on one of rox's marks starts that song.
  function timeAt(clientX: number): number {
    const box = tape!.getBoundingClientRect()
    const x = clientX - box.left
    const mark = picture(station, t, at).marks.find(m => Math.abs(m.x * box.width - x) < SNAP_PX)
    const time = mark ? mark.start : t - BUFFER_SECS + (x / box.width) * BUFFER_SECS
    return Math.min(Math.max(time, oldest()), t)
  }

  let dragging: number | null = null

  tape.addEventListener('pointerdown', (event) => {
    if (event.button !== 0)
      return

    // Without this the mousedown that follows takes focus off the playhead.
    event.preventDefault()
    dragging = event.pointerId
    tape.setPointerCapture(event.pointerId)
    seekTo(timeAt(event.clientX))
    head.focus({ preventScroll: true })
  })

  tape.addEventListener('pointermove', (event) => {
    if (dragging === event.pointerId) {
      seekTo(timeAt(event.clientX))
      return
    }

    if (event.pointerType !== 'mouse')
      return

    const box = tape.getBoundingClientRect()
    const behind = t - timeAt(event.clientX)
    hover.textContent = behind > 0 ? `-${clock(behind)}` : labels.live
    const f = Math.min(Math.max((event.clientX - box.left) / box.width, 0), 1)
    hover.style.left = `${f * 100}%`
    hover.style.translate = `${-f * 100}% 0`
    hover.classList.add('on')
  })

  const release = (event: PointerEvent): void => {
    if (dragging === event.pointerId)
      dragging = null
  }
  tape.addEventListener('pointerup', release)
  tape.addEventListener('pointercancel', release)
  tape.addEventListener('pointerleave', () => hover.classList.remove('on'))

  head.addEventListener('keydown', (event) => {
    const starts = station.songs.map(song => song.start).filter(start => start >= oldest() && start <= t)
    const moves: Record<string, () => number> = {
      ArrowLeft: () => at - 10,
      ArrowDown: () => at - 10,
      ArrowRight: () => at + 10,
      ArrowUp: () => at + 10,
      PageUp: () => [...starts].reverse().find(start => start < at - 1) ?? oldest(),
      PageDown: () => starts.find(start => start > at + 1) ?? t,
      Home: oldest,
      End: () => t,
    }

    const move = moves[event.key]
    if (!move)
      return

    event.preventDefault()
    seekTo(move())
  })

  // ── When to run ──

  pane?.addEventListener('rox:tab', (event) => {
    shown = (event as CustomEvent<{ on: boolean }>).detail.on
    wake()
  })

  new IntersectionObserver((entries) => {
    inView = entries.some(entry => entry.isIntersecting)
    wake()
  }, { rootMargin: '120px 0px' }).observe(figure)

  new ResizeObserver(() => {
    if (!started)
      return

    resize()
    draw()
  }).observe(tape)

  document.addEventListener('visibilitychange', update)
  document.addEventListener('rox:appearance', () => {
    if (!started)
      return

    readInk()
    draw()
  })
  still.addEventListener('change', update)
}
