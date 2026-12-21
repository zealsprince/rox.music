// The stage's capture files: which one a look and theme ask for at the
// stage's size, and their decoding, kept for the latest few.

import { WIDTH } from '../lib/docks'

export interface Captures {
  url: (id: string, isLight: boolean) => string
  capture: (path: string) => Promise<HTMLImageElement | null>
}

export function stageCaptures(stage: HTMLElement, shot: HTMLImageElement): Captures {
  // The capture at twice the size, for a frame drawn wider than the capture
  // in device pixels. The inline script in Opening.svelte asks for the same
  // file first, so this has to agree with it.
  const sharp = new Set((shot.dataset.sharp ?? '').split(' '))
  const url = (id: string, isLight: boolean): string => {
    const width = sharp.has(id) && stage.clientWidth * devicePixelRatio > WIDTH ? WIDTH * 2 : WIDTH

    return `${shot.dataset.shots}${id}-${isLight ? 'light' : 'dark'}-${width}.webp`
  }

  // Start decoding on intent, before the browser captures the old view.
  // Retain just the three latest requests, including in-flight
  // decodes, so stepping back doesn't reload a full-size capture.
  const captures = new Map<string, Promise<HTMLImageElement | null>>()
  function capture(path: string): Promise<HTMLImageElement | null> {
    const cached = captures.get(path)
    if (cached)
      return cached

    const image = new Image()
    image.decoding = 'async'
    image.src = path
    const ready = image.decode().then(() => image).catch(() => {
      if (captures.get(path) === ready)
        captures.delete(path)
      return null
    })
    captures.set(path, ready)
    if (captures.size > 3)
      captures.delete(captures.keys().next().value!)
    return ready
  }

  return { url, capture }
}
