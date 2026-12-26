// Where each workspace's screenshot splits into panels, as a tree of cuts
// measured in native pixels of the 1416 x 876 captures. A cut with a name can
// trade its two sides. Children keep their original rectangle when it does.
// Replacing a capture means measuring its cuts again.

interface Split {
  axis: 'x' | 'y'
  at: number
  /** Identifies a tradeable cut. Empty for a cut that stays put. */
  swap: string
  first?: Split
  last?: Split
}

function x(at: number, swap: string, first?: Split, last?: Split): Split {
  return { axis: 'x', at, swap, first, last }
}

function y(at: number, swap: string, first?: Split, last?: Split): Split {
  return { axis: 'y', at, swap, first, last }
}

// The hero also uses these cuts to keep the rounded ends of the sidebar
// in place when Now Playing and Next Up trade positions.
export const EVERGREEN_SIDEBAR = { x: 1096, top: 47, queue: 476, bottom: 782 }

const DOCKS: Record<string, Split> = {
  default: y(41, '', undefined, y(836, '', y(590, 'waveform', x(533, 'library'), x(1210, 'cover')))),
  foobar: y(70, '', undefined, y(837, '', x(311, 'library', y(545, 'cover', x(139, 'filter'))))),
  catrox: y(70, '', undefined, y(836, '', x(594, 'queue', y(509, 'metadata')))),
  llama: y(41, '', undefined, y(197, 'transport', y(117, 'spectrum', x(77, 'cover')))),
  metro: y(80, '', undefined, y(836, '', x(1054, 'artist', undefined, y(439, 'biography')))),
  phosphor: y(40, '', undefined, y(836, '', y(672, 'meter', x(374, 'tracks'), y(712, 'seek')))),
  critters: y(41, '', undefined, x(290, '', undefined, x(1127, '', y(433, 'queue', y(325, 'transport'))))),
  evergreen: y(EVERGREEN_SIDEBAR.top, '', undefined, y(EVERGREEN_SIDEBAR.bottom, '', x(238, 'navigation', undefined, x(EVERGREEN_SIDEBAR.x, 'playing', undefined, y(EVERGREEN_SIDEBAR.queue, 'queue'))))),
}

/** A part of a capture, in its native pixels. */
export interface Rect {
  x: number
  y: number
  w: number
  h: number
}

// Workspaces whose player stays one picture in the hero, and the part of each
// capture it shows. Diffuse's backdrop is one gradient across the window, so a
// trade would break it, and the hero leaves out its menu bar and the thin
// strip at its right edge. Each part keeps its capture's aspect ratio, so the
// player's box is the same size as every other workspace's. A part may run past
// the capture's foot, which the title covers. Diffuse's does, so the empty band
// above its cover doesn't open the hero.
export const STILL: Record<string, Rect> = {
  diffuse: { x: 15, y: 110, w: 1368, h: 846 },
}

// Parallel handles on a short strip sit a quarter of the way along, so they
// stay apart at phone widths.
const STAGGERED = ['spectrum', 'seek', 'transport']

export interface Panel {
  /** Source rectangle in the capture. */
  x: number
  y: number
  w: number
  h: number
  /** Where the panel sits now. */
  left: number
  top: number
}

export interface Handle {
  swap: string
  horizontal: boolean
  left: number
  top: number
}

export const WIDTH = 1416
export const HEIGHT = 876

export function layout(id: string, swaps: string[]): { panels: Panel[], handles: Handle[] } {
  const panels: Panel[] = []
  const handles: Handle[] = []

  function cut(node: Split | undefined, rect: { x: number, y: number, w: number, h: number }, left: number, top: number): void {
    if (!node) {
      panels.push({ ...rect, left, top })
      return
    }

    const { axis, at, swap } = node
    const horizontal = axis === 'x'
    const dim = horizontal ? 'w' : 'h'
    const a = at - rect[axis]
    const b = rect[dim] - a
    const flipped = swap !== '' && swaps.includes(swap)
    const edge = flipped ? b : a

    if (swap) {
      const across = STAGGERED.includes(swap) ? 0.26 : 0.5
      handles.push({
        swap,
        horizontal,
        left: left + (horizontal ? edge : rect.w * across),
        top: top + (horizontal ? rect.h / 2 : edge),
      })
    }

    cut(node.first, { ...rect, [dim]: a }, left + (horizontal && flipped ? b : 0), top + (!horizontal && flipped ? b : 0))
    cut(node.last, { ...rect, [axis]: at, [dim]: b }, left + (horizontal && !flipped ? a : 0), top + (!horizontal && !flipped ? a : 0))
  }

  cut(DOCKS[id] ?? DOCKS.default, { x: 0, y: 0, w: WIDTH, h: HEIGHT }, 0, 0)
  return { panels, handles }
}
