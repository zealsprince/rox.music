import type { Finish } from './grade'
import { WORKSPACES } from '../data/workspaces'

// What each workspace on the site shows: the presets rox ships, two to a
// workspace. Names are the files' own in rox, author first.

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
  // rox's Default paints in the playing cover's colours. With no cover that's
  // the palette.
  default: {
    presets: [p('crystal-palace', 'Serge + martin - crystal palace007c - NoWavesNoShapes - rox edit'), p('liquidity', 'Stahlregen & Flexi + Geiss - Liquidity (Dynamic Swirls) - mess nz - rox edit')],
    palette: true,
    finish: 'none',
  },
  foobar: {
    presets: [p('othello', 'suksma - n19 - othello - rox edit'), p('penultimate-neural-slipstream', 'Bmelgren - Penultimate Neural Slipstream 2 - rox edit')],
    palette: true,
    finish: 'none',
  },
  catrox: {
    presets: [p('badtriplands-9005', 'GLAM MIX -  Badtriplands 9005 - rox edit'), p('mashup-73', '$$$ Preset Pack Collection Mashup 73 - rox edit')],
    palette: true,
    finish: 'none',
  },
  // The classic skin gets loud, saturated presets in their own colours, on the
  // skin's pixel grid.
  llama: {
    presets: [p('stonecraft', 'Stahlregen & fiShbRaiN + flexi + Geiss + shifter - Stonecraft (dark tides mix)_2 - adm cork (v.) evil (v.) (not a verb list) - rox edit'), p('milkdrop2077-16825', 'MilkDrop2077.16825 - rox edit')],
    palette: false,
    finish: 'crunch',
  },
  // Metro's magenta is the second stripe in its texture in tokens.scss.
  metro: {
    presets: [p('cog-automaton', 'GLAM MIX -  Cog Automaton - rox edit'), p('chasers-09-sentinel', 'Eo.S. + Phat - chasers 09 sentinel - couldn\'t not - rox edit')],
    palette: true,
    finish: 'poster',
    highlight: '#f33a97',
  },
  phosphor: {
    presets: [p('milkdrop2077-22149', 'MilkDrop2077.22149 - rox edit'), p('milkdrop2077-1615', 'MilkDrop2077.1615 - rox edit')],
    palette: true,
    finish: 'scan',
    highlight: 'var(--look)',
  },
  critters: {
    presets: [p('game-of-life-3', 'Geiss - Game of Life 3 - rox edit'), p('470', '470 - rox edit')],
    palette: false,
    finish: 'dither',
  },
  diffuse: {
    presets: [p('alien-fish-pond', 'Flexi - alien fish pond [night mix] - rox edit'), p('sentinel-linearity', 'BDRV Eo.S. + Phat - sentinel linearity BDRV et  AL  rmx - rox edit')],
    palette: true,
    finish: 'soft',
  },
  evergreen: {
    presets: [p('gone-wrong', 'flexi - gone wrong [visitation 34] - rox edit'), p('003', '003 - rox edit')],
    palette: true,
    finish: 'none',
  },
}

// Every look's presets in the order the appearance bar lists the looks, so the
// dots never reshuffle when the look changes.
export const ROTATION: Preset[] = WORKSPACES.flatMap(({ id }) => LOOKS[id]?.presets ?? [])

// Where a look's own presets start in the rotation.
export function start(look: string): number {
  const first = (LOOKS[look] ?? LOOKS.default).presets[0]
  return Math.max(0, ROTATION.indexOf(first))
}
