// ── Hero variants ──

// The split variant frames the player at 8:7. The panel cuts in lib/docks.ts
// are measured on the wide capture, so the stage's panel trading is switched
// off there and this swaps the picture with the workspace in its place.

import { WIDTH } from '../lib/docks'

const root = document.documentElement

/** Same choice as the inline `pick` script in Opening.svelte. */
function tallUrl(shots: string, name: string): string {
  const size = devicePixelRatio > 1 || innerWidth > 1800 ? 2832 : 1416
  return `${shots}tall/${name}-${size}.webp`
}

/** Decodes the tall capture, or the wide one if there's no tall one yet. */
async function decoded(shots: string, name: string): Promise<HTMLImageElement> {
  for (const src of [tallUrl(shots, name), `${shots}${name}-${WIDTH}.webp`]) {
    const image = new Image()
    image.src = src
    try {
      await image.decode()
      return image
    }
    catch {}
  }

  throw new Error(`no capture for ${name}`)
}

export function wireHero(): void {
  if (root.dataset.hero !== 'split')
    return

  const stage = document.querySelector<HTMLElement>('[data-stage]')
  const shot = stage?.querySelector<HTMLImageElement>('[data-stage-shot]')
  if (!stage || !shot)
    return

  // wireStage looks for this attribute and leaves the stage alone without it.
  stage.removeAttribute('data-stage')

  const shots = shot.dataset.shots ?? ''
  const alts: Record<string, string> = JSON.parse(stage.dataset.alts ?? '{}')
  const look = (): string => root.dataset.look || 'default'
  const nameOf = (): string => `${look()}-${root.classList.contains('light') ? 'light' : 'dark'}`
  let shown = nameOf()
  let request = 0

  shot.alt = alts[look()] ?? shot.alt

  // The old picture stays up until the new one has decoded.
  document.addEventListener('rox:appearance', () => {
    const name = nameOf()
    if (name === shown)
      return

    shown = name
    const ticket = ++request
    decoded(shots, name).then((image) => {
      if (ticket !== request)
        return

      shot.onerror = null
      shot.src = image.src
      shot.alt = alts[look()] ?? shot.alt
    }).catch(() => {})
  })
}
