import type { Finish } from './grade'

// What each workspace on the site shows. Preset names are the files' own,
// author first, less the underscore some put in front to sort first.

export interface Preset {
  file: string
  name: string
}

export interface Treatment {
  presets: Preset[]
  // Colors: Palette in rox. Off is Colors: Preset.
  palette: boolean
  finish: Finish
  // A second colour for Palette in place of the look's ink.
  highlight?: string
}

const p = (file: string, name: string): Preset => ({ file, name })

export const LOOKS: Record<string, Treatment> = {
  // rox's defaults: the preset's own colours on the theme's ground.
  default: {
    presets: [p('liquid-arrows', 'Martin - liquid arrows'), p('swing-out-on-the-spiral', 'flexi - swing out on the spiral')],
    palette: false,
    finish: 'none',
  },
  foobar: {
    presets: [p('skylight', 'Eo.S. + Zylot - skylight (Stained Glass Majesty mix)'), p('reflections-on-black-tiles', 'martin - reflections on black tiles')],
    palette: true,
    finish: 'none',
  },
  catrox: {
    presets: [p('red-liquid-fire', 'Cope - The Neverending Explosion of Red Liquid Fire'), p('mindblob-mix', 'Flexi - mindblob mix')],
    palette: true,
    finish: 'none',
  },
  // The classic skin gets loud, saturated presets in their own colours.
  llama: {
    presets: [p('jelly-showoff-parade', 'Flexi + stahlregen - jelly showoff parade'), p('mig-049', 'Mig_049')],
    palette: false,
    finish: 'none',
  },
  // Metro's magenta is the second stripe in its texture in tokens.scss.
  metro: {
    presets: [p('patternton', 'flexi - patternton, district of media, capitol of the united abstractions of fractopia'), p('royal-mashup-197', '$$$ Royal - Mashup (197)')],
    palette: true,
    finish: 'poster',
    highlight: '#f33a97',
  },
  phosphor: {
    presets: [p('true-visionary', 'Zylot - True Visionary (Final Mix)'), p('cubetrace', 'Eo.S. + Phat - cubetrace - v2')],
    palette: true,
    finish: 'scan',
    highlight: 'var(--look)',
  },
  critters: {
    presets: [p('reaction-diffusion-2', 'Geiss - Reaction Diffusion 2'), p('thumb-drum', 'Geiss - Thumb Drum')],
    palette: false,
    finish: 'dither',
  },
  diffuse: {
    presets: [p('songflower', 'Aderrasi - Songflower (Moss Posy)'), p('hurricane-nightmare', 'Rovastar + Geiss - Hurricane Nightmare (Posterize Mix)')],
    palette: true,
    finish: 'soft',
  },
  evergreen: {
    presets: [p('mother-of-pearl', 'cope + martin - mother-of-pearl'), p('another-kind-of-groove', 'martin - another kind of groove')],
    palette: true,
    finish: 'none',
  },
}

// Next Preset walks the look's own presets first, then every other look's.
export function rotation(look: string): Preset[] {
  const own = (LOOKS[look] ?? LOOKS.default).presets
  const rest = Object.values(LOOKS).flatMap(entry => entry.presets).filter(preset => !own.includes(preset))
  return [...own, ...rest]
}
