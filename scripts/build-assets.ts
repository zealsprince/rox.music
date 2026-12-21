// Generates the app icons and social cards from the rox mark. The cards take
// their words from the en-CA catalog and set them in Martian Grotesk, outlined
// to paths from the site's own woff2, so the output doesn't depend on the
// host's fonts. It's still committed: the build doesn't run sharp.
//
//   npm run assets

import type { Font } from 'fontkit'
import { Buffer } from 'node:buffer'
import fs from 'node:fs/promises'
import path from 'node:path'
import process from 'node:process'
import { FluentBundle, FluentResource } from '@fluent/bundle'
import { create } from 'fontkit'
import sharp from 'sharp'
import { BARS, clock, MID, picture, PLATE as PLATE_ROW, REACH, Station } from '../src/lib/radio'

const STATIC = path.resolve('static')

// Same path as src/components/Logo.svelte.
const MARK
  = 'M257.04,474.529C122.391,341.297 61.981,140.351 211.128,59C210.725,59.398 '
    + '186.275,141.334 216.699,154.869C240.286,131.53 265.432,114.675 294.001,131.714'
    + 'C318.245,131.714 372.072,52.549 370.363,13.718C399.153,42.205 552.677,168.191 '
    + '361.83,355.767C361.177,356.409 277.04,454.74 257.04,474.529Z'

const INK = '#121212'
const AMBER = '#ffb300'

// --text-bright, --bg-panel and --bg-root from src/tokens.scss, dark. Only
// Llama sets a panel of its own.
const BRIGHT = '#f2f1ec'
const PANEL = '#1e1e1e'
const ROOT = '#151515'

const CARD_W = 1200
const CARD_H = 630

function iconSvg(size: number): string {
  // The mark is 336 x 464.8. Fit it to 62% of the square by height and centre it.
  const scale = (size * 0.62) / 464.8
  const x = (size - 336 * scale) / 2 - 122 * scale
  const y = (size - 464.8 * scale) / 2 - 11.7 * scale
  return `<svg xmlns="http://www.w3.org/2000/svg" width="${size}" height="${size}">
  <rect width="${size}" height="${size}" fill="${INK}"/>
  <g transform="translate(${x} ${y}) scale(${scale})">
    <path d="${MARK}" fill="${AMBER}"/>
  </g>
</svg>`
}

// ── Looks ──

type Rgb = [number, number, number]

function rgb(hex: string): Rgb {
  return [1, 3, 5].map(at => Number.parseInt(hex.slice(at, at + 2), 16)) as Rgb
}

function hex(colour: Rgb): string {
  return `#${colour.map(c => Math.round(Math.min(255, Math.max(0, c))).toString(16).padStart(2, '0')).join('')}`
}

/** `color-mix(in srgb, a share%, b)`, rounded to bytes the way the page paints it. */
function mix(a: string, share: number, b: string): string {
  const [x, y] = [rgb(a), rgb(b)]
  return hex(x.map((c, i) => c * share + y[i] * (1 - share)) as Rgb)
}

/** An `#rrggbbaa` token as an SVG paint and its opacity. */
function paint(token: string, attribute = 'fill'): string {
  const alpha = token.length === 9 ? Number.parseInt(token.slice(7), 16) / 255 : 1
  return `${attribute}="${token.slice(0, 7)}" ${attribute}-opacity="${alpha.toFixed(3)}"`
}

/**
 * CSS `hue-rotate(hue) saturate(sat)` as one matrix, the filter the hero puts
 * on the amber ridges to turn them to the look. The rows are the Filter
 * Effects spec's.
 */
function tone(hue: number, sat: number): number[][] {
  const a = hue * Math.PI / 180
  const [c, s] = [Math.cos(a), Math.sin(a)]
  const rotate = [
    [0.213 + c * 0.787 - s * 0.213, 0.715 - c * 0.715 - s * 0.715, 0.072 - c * 0.072 + s * 0.928],
    [0.213 - c * 0.213 + s * 0.143, 0.715 + c * 0.285 + s * 0.14, 0.072 - c * 0.072 - s * 0.283],
    [0.213 - c * 0.213 - s * 0.787, 0.715 - c * 0.715 + s * 0.715, 0.072 + c * 0.928 + s * 0.072],
  ]
  const saturate = [
    [0.213 + 0.787 * sat, 0.715 - 0.715 * sat, 0.072 - 0.072 * sat],
    [0.213 - 0.213 * sat, 0.715 + 0.285 * sat, 0.072 - 0.072 * sat],
    [0.213 - 0.213 * sat, 0.715 - 0.715 * sat, 0.072 + 0.928 * sat],
  ]

  return saturate.map(row => [0, 1, 2].map(j => row.reduce((sum, v, k) => sum + v * rotate[k][j], 0)))
}

function toned(colour: string, matrix: number[][]): string {
  const c = rgb(colour)
  return hex(matrix.map(row => row.reduce((sum, v, k) => sum + v * c[k], 0)) as Rgb)
}

/** A CSS linear-gradient's angle as an SVG gradient line across the card. */
function across(angle: number): string {
  const a = angle * Math.PI / 180
  const [dx, dy] = [Math.sin(a), -Math.cos(a)]
  const half = (Math.abs(CARD_W * dx) + Math.abs(CARD_H * dy)) / 2
  const [cx, cy] = [CARD_W / 2, CARD_H / 2]

  return `gradientUnits="userSpaceOnUse" x1="${(cx - dx * half).toFixed(1)}" y1="${(cy - dy * half).toFixed(1)}" `
    + `x2="${(cx + dx * half).toFixed(1)}" y2="${(cy + dy * half).toFixed(1)}"`
}

/** `repeating-linear-gradient(0deg, colour 0 line, transparent line pitch)`, counted up from the foot. */
function rules(colour: string, line: number, pitch: number): string {
  const lines = Array.from({ length: Math.ceil(CARD_H / pitch) }, (_, k) => CARD_H - k * pitch - line)
  return `<path ${paint(colour)} d="${lines.map(y => `M0 ${y}h${CARD_W}v${line}h-${CARD_W}z`).join('')}"/>`
}

/** A CSS linear-gradient as a full-card rect. Stops are `[offset, #rrggbbaa]`, transparent where there's no colour. */
function sheet(id: string, angle: number, stops: [number, string?][]): string {
  const marks = stops.map(([at, colour]) => colour
    ? `<stop offset="${at}" stop-color="${colour.slice(0, 7)}" stop-opacity="${(Number.parseInt(colour.slice(7) || 'ff', 16) / 255).toFixed(3)}"/>`
    : `<stop offset="${at}" stop-opacity="0"/>`)

  return `<linearGradient id="${id}" ${across(angle)}>${marks.join('')}</linearGradient>`
    + `<rect width="${CARD_W}" height="${CARD_H}" fill="url(#${id})"/>`
}

/** `repeating-radial-gradient(circle at x y, colour 0 1px, transparent 1px pitch)`. */
function rings(colour: string, x: number, y: number, pitch: number): string {
  const reach = Math.hypot(Math.max(x, CARD_W - x), Math.max(y, CARD_H - y))
  const circles = Array.from({ length: Math.ceil(reach / pitch) }, (_, k) => `<circle cx="${x}" cy="${y}" r="${k * pitch + 0.5}"/>`)
  return `<g fill="none" ${paint(colour, 'stroke')}>${circles.join('')}</g>`
}

interface Look {
  /** `--look`. The headline's phrase, the mark and the glow's source. */
  colour: string
  /** `--bg-panel` where the look sets its own, for `--bg-plate`. */
  panel?: string
  /** `--hue` and `--sat`, which turn the amber ridges to the look. */
  hue: number
  sat?: number
  /** `--texture`, which the hero lays over its artwork, as SVG. */
  texture?: string
  /** Phosphor sets its headings in Departure Mono, with a bloom. */
  pixel?: boolean
}

// From src/tokens.scss, the dark theme. Default has no texture: its artwork is
// the amber glow instead.
const LOOKS = {
  default: { colour: AMBER, hue: 0 },
  foobar: { colour: '#94c6ff', hue: 170, sat: 0.56, texture: rules('#618eb323', 1, 22) },
  catrox: { colour: '#ffbb75', hue: -14, texture: rings('#fae1b52b', CARD_W * 0.75, CARD_H / 2, 6) },
  llama: {
    colour: '#b5ed51',
    panel: '#171b26',
    hue: 62,
    texture: rules('#1a19475c', 2, 5) + sheet('llama-shade', 145, [[0.2], [1, '#3733a250']]),
  },
  metro: {
    colour: '#91bcff',
    hue: 193,
    texture: sheet('metro-bands', 125, [[0.51], [0.51, '#f33a9729'], [0.6, '#f33a9729'], [0.6], [0.87], [0.87, '#0841ff30'], [1, '#0841ff30']]),
  },
  phosphor: { colour: '#62f470', hue: 86, sat: 1.55, texture: rules('#07180740', 1, 4), pixel: true },
  evergreen: { colour: '#68dda8', hue: 115, texture: sheet('evergreen-shade', 120, [[0.44], [1, '#18795633']]) },
} satisfies Record<string, Look>

type LookId = keyof typeof LOOKS

// ── Type ──

const FACE = create(await fs.readFile(path.join(STATIC, 'fonts/martian-grotesk-latin.woff2'))) as Font
// Phosphor's pixel face, drawn on an 11 unit grid. A size that's a multiple of
// 11 puts every pixel on whole card pixels.
const PIXEL = create(await fs.readFile(path.join(STATIC, 'fonts/departure-mono-latin.woff2'))) as Font
const MONO = create(await fs.readFile(path.join(STATIC, 'fonts/martian-mono-latin.woff2'))) as Font

interface Style {
  size: number
  wght: number
  wdth: number
  /** In em, like CSS letter-spacing. */
  tracking: number
  /** Degrees, leaning right. */
  skew?: number
  fill: string
  /** A static face in place of Martian Grotesk's axes. */
  face?: Font
  /** Px added to each space, like CSS word-spacing. */
  spacing?: number
}

/** A line of text as outlines, and how wide it sets. */
interface Line {
  width: number
  draw: (x: number, baseline: number) => string
}

// The headline's two halves in src/components/home/Opening.svelte: the
// lead-in, then the coloured phrase.
const LEAD = { wght: 690, wdth: 78, tracking: -0.055, fill: BRIGHT }
const PHRASE = { wght: 895, wdth: 104, tracking: -0.055, skew: 12 }

function setLine(text: string, style: Style): Line {
  const font = style.face ?? FACE.getVariation({ wght: style.wght, wdth: style.wdth })
  const run = font.layout(text)
  const scale = style.size / font.unitsPerEm
  const tracking = style.tracking * style.size

  const glyphs: string[] = []
  let pen = 0

  run.glyphs.forEach((glyph, i) => {
    const d = glyph.path.toSVG()
    const at = pen + run.positions[i].xOffset * scale
    if (d)
      glyphs.push(`<path transform="translate(${at.toFixed(2)} 0) scale(${scale} ${-scale})" d="${d}"/>`)

    // The page tracks spaces too, which at card size runs the words
    // together. Spaces keep their full width here.
    const space = glyph.codePoints.includes(32)
    pen += run.positions[i].xAdvance * scale + (space ? style.spacing ?? 0 : tracking)
  })

  // CSS adds the tracking after the last letter as well. Measure the ink.
  const width = pen - tracking
  const skew = -(style.skew ?? 0)

  return {
    width,
    draw: (x, baseline) => `<g transform="translate(${x.toFixed(2)} ${baseline.toFixed(2)}) skewX(${skew})" `
      + `fill="${style.fill}">${glyphs.join('')}</g>`,
  }
}

/** The mark and the name, as in the site header. The mark takes the look's colour. */
function brand(size: number, colour: string, face?: Font): Line {
  // A pixel name is Departure Display's 74%, snapped to the grid, with the
  // header's tight tracking as one pixel.
  const name = face
    ? setLine('rox', { size: Math.round(size * 0.74 / 11) * 11, wght: 400, wdth: 100, tracking: -1 / 11, fill: BRIGHT, face })
    : setLine('rox', { size, wght: 820, wdth: 100, tracking: -0.085, fill: BRIGHT })
  const markHeight = size * 0.98
  const scale = markHeight / 464.8
  const markWidth = 336 * scale
  const gap = size * 0.19

  return {
    width: markWidth + gap + name.width,
    draw: (x, baseline) => {
      // The mark's point dips under the baseline, the way the header nudges
      // it down.
      const top = baseline - markHeight * 0.8
      return `<g transform="translate(${(x - 122 * scale).toFixed(2)} ${(top - 11.7 * scale).toFixed(2)}) `
        + `scale(${scale})"><path d="${MARK}" fill="${colour}"/></g>${name.draw(face ? Math.round(x + markWidth + gap) : x + markWidth + gap, baseline)}`
    },
  }
}

// ── Copy ──

const CATALOG = new FluentBundle('en-CA', { useIsolating: false })
CATALOG.addResource(new FluentResource(await fs.readFile(path.resolve('src/locales/en-CA/rox.ftl'), 'utf8')))

/** A message's value, or one of its attributes as `id.attribute`. */
function copy(id: string): string {
  const [key, attribute] = id.split('.')
  const message = CATALOG.getMessage(key)
  const value = attribute ? message?.attributes[attribute] : message?.value
  if (!value)
    throw new Error(`no ${id} in the en-CA catalog`)

  return CATALOG.formatPattern(value)
}

function widest(lines: Line[]): number {
  return Math.max(...lines.map(line => line.width))
}

/** The headline's two styles at `size`, in the look's face and colour. */
function styles(size: number, look: Look): [Style, Style] {
  if (!look.pixel)
    return [{ size, ...LEAD }, { size, ...PHRASE, fill: look.colour }]

  // Phosphor's lead-in is Departure Display, the face at 74%, and its phrase
  // Departure Mono at 0.89em, upright. Each snaps to the pixel grid, and the
  // pulled-in word space is two of its pixels.
  const lead = Math.round(size * 0.74 / 11) * 11
  const phrase = Math.round(size * 0.89 / 11) * 11
  const pixel = { wght: 400, wdth: 100, tracking: 0, face: PIXEL }

  return [
    { size: lead, ...pixel, spacing: -lead * 2 / 11, fill: BRIGHT },
    { size: phrase, ...pixel, spacing: -phrase * 2 / 11, fill: look.colour },
  ]
}

/**
 * Two lines in the hero's style, the second one as the coloured phrase. The
 * catalog's `_..._` marks the phrase where it has one. Otherwise the break
 * goes where the longer line comes out shortest, or after `lead` words.
 */
function headline(text: string, size: number, look: Look, lead?: number): Line[] {
  const [first, second] = styles(size, look)
  const marked = text.split('_').map(part => part.trim()).filter(Boolean)
  if (marked.length === 2)
    return [setLine(marked[0], first), setLine(marked[1], second)]

  const words = text.split(' ')
  const breaks = lead ? [lead] : words.slice(1).map((_, i) => i + 1)
  let best: Line[] = []

  for (const at of breaks) {
    const pair = [
      setLine(words.slice(0, at).join(' '), first),
      setLine(words.slice(at).join(' '), second),
    ]
    if (!best.length || widest(pair) < widest(best))
      best = pair
  }

  return best
}

// ── Radio ──

// The Radio tab's figure from src/components/home/RadioFigure.svelte, drawn
// from the same seeded station. The page's first frame has the buffer a third
// empty, so the card goes on until it's full, and puts the playhead where
// opening() does: at the start of the song before the one on air. Sizes are
// in `em`, the figure's font size.

const AT = 1100
const STATION = new Station()
STATION.reach(AT)
const HEAD = STATION.songs[STATION.songs.indexOf(STATION.at(AT)!) - 1].start
const STILL = picture(STATION, AT, HEAD)

// --text-muted and --text-faint, dark.
const MUTED = '#94938f'
const FAINT = '#8d8c88'

function label(text: string, size: number, fill: string, wght = 500): Line {
  return setLine(text, { size, wght, wdth: 100, tracking: 0, fill, face: MONO.getVariation({ wght }) })
}

/** The tape, `w` by `h`, with the clock above it and the lengths and LIVE under it. */
function tape(w: number, h: number, colour: string, plate: string, em: number): string {
  const sx = w / 1000
  const step = 1000 / BARS
  const wide = step * 0.56
  const parts: string[] = []

  parts.push(`<path d="M0 ${MID * h}H${(STILL.lead * w).toFixed(1)}" stroke="${FAINT}" stroke-width="1.5" stroke-dasharray="5 5"/>`)

  for (const span of STILL.spans) {
    const fill = span.on ? `fill="${colour}" fill-opacity="0.16"` : `fill="${BRIGHT}" fill-opacity="0.06"`
    parts.push(`<rect x="${((span.x0 * 1000 + 3) * sx).toFixed(1)}" y="${PLATE_ROW * h}" width="${(((span.x1 - span.x0) * 1000 - 6) * sx).toFixed(1)}" `
      + `height="${(1 - PLATE_ROW) * h}" rx="${12 * sx}" ry="${h * 0.04}" ${fill}/>`)
  }

  // Ahead of the playhead in the ink, behind it in grey.
  for (const bar of STILL.bars) {
    const fill = bar.ahead ? `fill="${colour}"` : `fill="${MUTED}" fill-opacity="0.55"`
    parts.push(`<rect x="${((bar.x * 1000 + (step - wide) / 2) * sx).toFixed(1)}" y="${((MID - bar.h * REACH / 2) * h).toFixed(1)}" `
      + `width="${(wide * sx).toFixed(1)}" height="${(bar.h * REACH * h).toFixed(1)}" ${fill}/>`)
  }

  for (const mark of STILL.marks)
    parts.push(`<path d="M${(mark.x * w).toFixed(1)} 0V${(PLATE_ROW - 0.02) * h}" stroke="${BRIGHT}" stroke-width="2"/>`)

  // Where the station comes in.
  parts.push(`<filter id="arrive" x="-2000%" y="-20%" width="4100%" height="140%"><feGaussianBlur stdDeviation="9"/></filter>`
    + `<rect x="${w - 3}" y="${-0.04 * h}" width="7" height="${1.08 * h}" fill="${colour}" fill-opacity="0.55" filter="url(#arrive)"/>`
    + `<rect x="${w - 1}" y="${-0.04 * h}" width="3" height="${1.08 * h}" rx="1.5" fill="${colour}"/>`)

  for (const length of STILL.lengths) {
    const text = label(length.text, em, MUTED)
    parts.push(text.draw(length.x * w - text.width / 2, h + 1.4 * em))
  }

  const live = label(copy('home-radio-fig.live'), em, MUTED, 700)
  parts.push(
    `<circle cx="${w - live.width - 0.8 * em}" cy="${h + 1.05 * em}" r="${0.3 * em}" fill="${MUTED}"/>`,
    live.draw(w - live.width, h + 1.4 * em),
  )

  // The playhead, with its clock pill set along the line by how far in it
  // sits, so the pill stays inside the frame at either end.
  const head = STILL.head * w
  const clockText = label(`-${clock(AT - HEAD)}`, em, ROOT, 600)
  const pillW = clockText.width + 1.2 * em
  const pillH = 1.6 * em
  const pillX = head - STILL.head * pillW
  parts.push(
    `<rect x="${head - 1}" y="-10" width="2" height="${h + 14}" fill="${BRIGHT}"/>`,
    `<circle cx="${head}" cy="-8" r="6" fill="${BRIGHT}" stroke="${plate}" stroke-width="3"/>`,
    `<rect x="${pillX}" y="${-18 - pillH}" width="${pillW}" height="${pillH}" rx="${pillH / 2}" fill="${BRIGHT}"/>`,
    clockText.draw(pillX + 0.6 * em, -18 - pillH / 2 + 0.37 * em),
  )

  return parts.join('')
}

/** The Radio figure close up: the tape filling the window, the clock over it. */
function radio(width: number, look: Look): Figure {
  const em = 21
  const pad = 44
  const top = 84
  const plate = mix(look.colour, 0.05, PANEL)

  return {
    height: 340,
    svg: `<rect width="${width}" height="340" fill="${plate}"/>`
      + `<g transform="translate(${pad} ${top})">${tape(width - 2 * pad, 182, look.colour, plate, em)}</g>`,
  }
}

// ── Cards ──

/** Source pixels to keep. Anything left out runs to the image's edge. */
interface Region {
  left?: number
  top?: number
  width?: number
  height?: number
}

/**
 * A static image cut to exactly `width` x `height`, so the SVG never resamples
 * it. `crop` comes out of the source first, and `matrix` recolours it.
 */
async function fitted(file: string, width: number, height?: number, crop?: Region, matrix?: number[][]): Promise<string> {
  const image = sharp(path.resolve(file))
  if (crop) {
    const { width: full = 1, height: tall = 1 } = await image.metadata()
    const { left = 0, top = 0 } = crop
    image.extract({ left, top, width: crop.width ?? full - left, height: crop.height ?? tall - top })
  }

  if (matrix)
    image.recomb(matrix as [[number, number, number], [number, number, number], [number, number, number]])

  const png = await image
    .resize({ width, height, fit: 'cover', kernel: 'lanczos3' })
    .png()
    .toBuffer()
  return `data:image/png;base64,${png.toString('base64')}`
}

/** A picture drawn for the card, `width` wide from its top left. */
interface Figure {
  height: number
  svg: string
}

interface Card {
  file: string
  message: string
  /** Words on the headline's first line, where the balanced break splits a phrase. */
  lead?: number
  /** The look the card is drawn in. Default when it's about none. */
  look?: LookId
  /** From the repo root: a capture the site serves, or source art under assets/. */
  shot?: string
  /**
   * How wide the capture's window sits on the card. A 16:9 capture runs
   * narrower, so its whole height shows under the headline.
   */
  shotWidth?: number
  /**
   * The part of the capture to show. The captures carry the Linux and Windows
   * window buttons, which a macOS card mustn't show.
   */
  crop?: Region
  /** Drawn in the window in place of a capture. */
  figure?: (width: number, look: Look) => Figure
}

// The headline's longer line stays inside this, clear of a rounded crop's
// corners.
const HEAD_ROOM = 1000
const HEAD_SIZE = 80

const SHOT_W = 940
const SHOT_TOP = 318

/** The look's surfaces and artwork for one card. */
interface Scene {
  look: Look
  plate: string
  glow: string
  ridges: string
}

const scenes = new Map<LookId, Scene>()

async function scene(id: LookId): Promise<Scene> {
  const known = scenes.get(id)
  if (known)
    return known

  const look: Look = LOOKS[id]
  const sat = look.sat ?? 1
  const matrix = tone(look.hue, sat)
  const plain = look.hue === 0 && sat === 1

  const made = {
    look,
    plate: mix(look.colour, 0.05, look.panel ?? PANEL),
    glow: plain ? '#ffbd00' : toned('#ffbd00', matrix),
    ridges: await fitted('static/home/ridges.webp', CARD_W, CARD_H, undefined, plain ? undefined : matrix),
  }
  scenes.set(id, made)
  return made
}

/**
 * 1200x630 Open Graph card, laid out like the home page's opening: the
 * contour artwork, the headline centred over it, the player rising from the
 * foot.
 */
async function cardSvg(card: Card): Promise<string> {
  const { look, plate, glow, ridges } = await scene(card.look ?? 'default')
  const mark = brand(54, look.colour, look.pixel ? PIXEL : undefined)
  const text = copy(card.message)

  // A pixel face only comes in whole grid steps, so this may take more than one.
  let lines = headline(text, HEAD_SIZE, look, card.lead)
  for (let size = HEAD_SIZE; widest(lines) > HEAD_ROOM; size--)
    lines = headline(text, Math.min(size - 1, Math.floor(HEAD_SIZE * HEAD_ROOM / widest(lines))), look, card.lead)

  const [lead, phrase] = lines
  const centre = (line: Line): number => {
    const x = (CARD_W - line.width) / 2
    return look.pixel ? Math.round(x) : x
  }

  // A window that ends above the foot gets the outline's bottom edge too.
  const w = card.shotWidth ?? SHOT_W
  const x = (CARD_W - w) / 2
  let h: number
  let picture: string

  if (card.figure) {
    const figure = card.figure(w, look)
    h = figure.height
    picture = `<g clip-path="url(#frame)"><rect x="${x}" y="${SHOT_TOP}" width="${w}" height="${h}" fill="${ROOT}"/>`
      + `<g transform="translate(${x} ${SHOT_TOP})">${figure.svg}</g></g>`
  }
  else {
    const shot = card.shot!
    const meta = await sharp(path.resolve(shot)).metadata()
    const crop = card.crop ?? {}
    const width = crop.width ?? (meta.width ?? 1) - (crop.left ?? 0)
    const height = crop.height ?? (meta.height ?? 1) - (crop.top ?? 0)
    h = Math.round(w * height / width)
    picture = `<image href="${await fitted(shot, w, undefined, card.crop)}" x="${x}" y="${SHOT_TOP}" width="${w}" height="${h}" clip-path="url(#frame)"/>`
  }

  const outline = SHOT_TOP + h > CARD_H ? h : h - 1

  // Phosphor's headings bloom, dark only: text-shadow 0 0 0.35em in the
  // look at 55%.
  const bloom = look.pixel ? ' filter="url(#bloom)"' : ''

  return `<svg xmlns="http://www.w3.org/2000/svg" width="${CARD_W}" height="${CARD_H}">
  <defs>
    <radialGradient id="glow" cx="0.5" cy="0.7" r="0.6">
      <stop offset="0" stop-color="${glow}" stop-opacity="0.3"/>
      <stop offset="1" stop-color="${glow}" stop-opacity="0"/>
    </radialGradient>
    <radialGradient id="wash" cx="0.5" cy="0.3" r="0.5">
      <stop offset="0" stop-color="${plate}" stop-opacity="0.85"/>
      <stop offset="1" stop-color="${plate}" stop-opacity="0"/>
    </radialGradient>
    <linearGradient id="texture-fade" ${across(115)}>
      <stop offset="0.25" stop-color="#fff" stop-opacity="0"/>
      <stop offset="0.8" stop-color="#fff"/>
    </linearGradient>
    <mask id="texture-mask">
      <rect width="${CARD_W}" height="${CARD_H}" fill="url(#texture-fade)"/>
    </mask>
    <clipPath id="frame">
      <rect x="${x}" y="${SHOT_TOP}" width="${w}" height="${h}" rx="12"/>
    </clipPath>
    <filter id="shadow" x="-10%" y="-20%" width="120%" height="140%">
      <feDropShadow dx="0" dy="10" stdDeviation="18" flood-color="#000" flood-opacity="0.6"/>
    </filter>
    <filter id="bloom" x="-10%" y="-50%" width="120%" height="200%">
      <feGaussianBlur in="SourceAlpha" stdDeviation="${(HEAD_SIZE * 0.35 / 2).toFixed(1)}" result="spread"/>
      <feFlood flood-color="${look.colour}" flood-opacity="0.55"/>
      <feComposite operator="in" in2="spread"/>
      <feMerge><feMergeNode/><feMergeNode in="SourceGraphic"/></feMerge>
    </filter>
  </defs>

  <rect width="${CARD_W}" height="${CARD_H}" fill="${plate}"/>
  <image href="${ridges}" width="${CARD_W}" height="${CARD_H}"/>
  ${look.texture ? `<g mask="url(#texture-mask)">${look.texture}</g>` : ''}
  <rect width="${CARD_W}" height="${CARD_H}" fill="url(#glow)"/>
  <rect width="${CARD_W}" height="${CARD_H}" fill="url(#wash)"/>

  ${mark.draw(centre(mark), 96)}
  <g${bloom}>${lead.draw(centre(lead), 196)}${phrase.draw(centre(phrase), 276)}</g>

  <rect x="${x}" y="${SHOT_TOP}" width="${w}" height="${h}" rx="12" fill="#000" filter="url(#shadow)"/>
  ${picture}
  <rect x="${x + 0.5}" y="${SHOT_TOP + 0.5}" width="${w - 1}" height="${outline}" rx="12" fill="none" stroke="#ffffff33"/>
</svg>`
}

const CARDS: Card[] = [
  { file: 'social/default.png', message: 'home-hero', shot: 'static/screenshots/default-dark-2832.webp' },
  { file: 'social/download.png', message: 'download-title', shot: 'static/screenshots/default-dark-2832.webp' },
  // A frame of the home page's Milkdrop tab in Default, dark: othello (suksma
  // n19) five seconds after its dot was picked.
  { file: 'social/visualizer.png', message: 'viz-h1', shot: 'assets/social/milkdrop-othello.png', crop: { top: 140 } },
  { file: 'social/foobar2000.png', message: 'fb-h1', look: 'foobar', shot: 'static/screenshots/foobar-dark-2832.webp' },
  { file: 'social/musicbee.png', message: 'musicbee-h1', lead: 3, look: 'metro', shot: 'static/screenshots/metro-dark-2832.webp' },
  { file: 'social/mp3tag.png', message: 'mp3tag-h1', shot: 'assets/content/setup-tagging.png' },
  { file: 'social/linux.png', message: 'linux.h1', lead: 5, look: 'phosphor', shot: 'static/screenshots/phosphor-dark-2832.webp', shotWidth: 1000, crop: { left: 750, top: 1028, height: 650 } },
  { file: 'social/macos.png', message: 'macos.h1', look: 'evergreen', shot: 'static/screenshots/evergreen-dark-2832.webp', crop: { top: 88 } },
  { file: 'social/windows.png', message: 'windows.h1', lead: 6, look: 'llama', shot: 'static/screenshots/llama-dark-2832.webp' },
  { file: 'social/plugins.png', message: 'plg-h1', shot: 'assets/content/plugins-shelf.png', shotWidth: 700 },
  { file: 'social/stream.png', message: 'strm-h1', figure: radio },
  { file: 'social/setups.png', message: 'setup-h1', shot: 'assets/content/setup-health-tiles.png', shotWidth: 600 },
  { file: 'social/catrox.png', message: 'catrox-h1', look: 'catrox', shot: 'static/screenshots/catrox-dark-2832.webp' },
  { file: 'social/nekorox.png', message: 'neko-h1', lead: 4, shot: 'assets/content/nekorox.png' },
]

const ICONS = [
  { file: 'icon-180.png', size: 180 },
  { file: 'icon-192.png', size: 192 },
  { file: 'icon-512.png', size: 512 },
]

async function write(file: string, png: Buffer): Promise<void> {
  const out = path.join(STATIC, file)
  await fs.mkdir(path.dirname(out), { recursive: true })
  await fs.writeFile(out, png)
  console.log(`${file.padEnd(24)} ${Math.round(png.length / 1024)} KB`)
}

async function main(): Promise<void> {
  for (const icon of ICONS)
    await write(icon.file, await sharp(Buffer.from(iconSvg(icon.size))).png({ compressionLevel: 9 }).toBuffer())

  // The artwork and the capture make a full-colour PNG of 600 KB and up, and
  // some messengers skip a preview past about 300 KB. A palette brings each
  // under. 128 colours turns the album art muddy and drops the Milkdrop
  // greens, so it stays at 256.
  for (const card of CARDS) {
    const svg = await cardSvg(card)
    const png = await sharp(Buffer.from(svg))
      .png({ compressionLevel: 9, palette: true, colours: 256, dither: 0.6 })
      .toBuffer()
    await write(card.file, png)
  }
}

main().catch((error: Error) => {
  console.error(error.message)
  process.exit(1)
})
