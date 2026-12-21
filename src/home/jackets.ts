// ── Exchange jackets ──

// The line drawing on each record sleeve sways while the tile is hovered or
// has keyboard focus. CSS can't scale a looping animation by a hover amount
// without var() inside @keyframes, which browsers update unevenly and which
// snapped mid-loop. So each tile keeps an amount that springs toward 0 or 1,
// and the loop's clock only runs while that amount is above zero. The sleeve
// and disc stay on CSS transitions.

import { still } from './active'

// A loop of the drawing in seconds, and how far each stroke lags the one
// before it.
const LOOP = 2.5
const LAG = 0.052

// A critically damped spring at this rate settles in about 0.6 s and starts
// from rest, so the sway eases in and out from wherever it was.
const RATE = 9

type Pose = (w: number) => string

const POSES: Record<string, Pose> = {
  workspace: w => `translate(${8 * w}px, ${-9 * w}px) rotate(${17 * w}deg)`,
  object: w => `rotate(${-50 * w}deg) scaleX(${1 - 0.38 * w})`,
  plugin: w => `skewX(${18 * w}deg) translateX(${10 * w}px)`,
  renderer: w => `scale(${1 + 0.2 * w}, ${1 - 0.28 * w}) translateY(${7 * w}px)`,
}

interface Tile {
  strokes: SVGGElement[]
  pose: Pose
  amount: number
  speed: number
  clock: number
  hovered: boolean
  focused: boolean
}

export function wireJackets(): void {
  const links = document.querySelectorAll<HTMLAnchorElement>('#exchange .collection > a[data-kind]')
  if (!links.length)
    return

  const tiles: Tile[] = []
  let frame = 0
  let last = 0

  function step(now: number): void {
    // A long gap (a background tab) shouldn't fling the spring.
    const dt = Math.min((now - last) / 1000, 1 / 30)
    last = now
    let moving = false

    for (const tile of tiles) {
      const target = tile.hovered || tile.focused ? 1 : 0
      tile.speed += (RATE * RATE * (target - tile.amount) - 2 * RATE * tile.speed) * dt
      tile.amount += tile.speed * dt

      // Parked: strokes go back to their own shapes and the clock stops.
      if (target === 0 && tile.amount < 0.001 && Math.abs(tile.speed) < 0.001) {
        tile.amount = 0
        tile.speed = 0
        for (const g of tile.strokes)
          g.style.transform = ''
        continue
      }

      moving = true
      tile.clock += dt

      tile.strokes.forEach((g, n) => {
        const turn = (tile.clock + n * LAG) / LOOP
        const sway = (1 - Math.cos(turn * 2 * Math.PI)) / 2
        g.style.transform = tile.pose(tile.amount * sway)
      })
    }

    frame = moving ? requestAnimationFrame(step) : 0
  }

  const wake = (): void => {
    if (frame || still.matches)
      return

    last = performance.now()
    frame = requestAnimationFrame(step)
  }

  for (const link of links) {
    const pose = POSES[link.dataset.kind ?? '']
    if (!pose)
      continue

    const tile: Tile = {
      strokes: [...link.querySelectorAll<SVGGElement>('.jacket g')],
      pose,
      amount: 0,
      speed: 0,
      clock: 0,
      hovered: false,
      focused: false,
    }
    tiles.push(tile)

    // Touch gets no hover state in the CSS either, so only a mouse or pen
    // counts here.
    link.addEventListener('pointerenter', (event) => {
      tile.hovered = event.pointerType !== 'touch'
      wake()
    })
    for (const type of ['pointerleave', 'pointercancel']) {
      link.addEventListener(type, () => {
        tile.hovered = false
        wake()
      })
    }

    link.addEventListener('focus', () => {
      tile.focused = link.matches(':focus-visible')
      wake()
    })
    link.addEventListener('blur', () => {
      tile.focused = false
      wake()
    })
  }

  // Reduced motion parks every drawing in its own shape at once. A tile
  // still hovered when the setting goes off picks the sway back up.
  still.addEventListener('change', () => {
    if (!still.matches) {
      wake()
      return
    }

    cancelAnimationFrame(frame)
    frame = 0

    for (const tile of tiles) {
      tile.amount = 0
      tile.speed = 0
      for (const g of tile.strokes)
        g.style.transform = ''
    }
  })
}
