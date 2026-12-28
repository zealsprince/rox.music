// ── Llama's pixel grid ──
//
// rox draws Llama on one pixel grid and puts its visuals through a small
// shader, Crunch, that samples the frame once per skin pixel and cuts the
// colours down with an ordered dither. The home page's figures do the same.

// A skin pixel, in CSS pixels.
export const CELL = 3

// Crunch's colour steps at the dither Llama sets, mix(31, 5, 0.6).
export const STEPS = 15.4

const BAYER = [0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5]

/** The dither's threshold for a cell, 0..1. */
export function bayer(x: number, y: number): number {
  return (BAYER[(y & 3) * 4 + (x & 3)] + 0.5) / 16
}

export function pixelated(): boolean {
  return document.documentElement.dataset.look === 'llama'
}
