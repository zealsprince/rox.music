// The hero's headline and lede follow the workspace. Opening.svelte renders
// Default's and carries every workspace's in `data-heads`. Its inline scripts
// put the stored workspace's in place before first paint, and this keeps them
// in step after that.

/** A run of headline text, and whether it's the coloured phrase. */
type Segment = [text: string, em: 0 | 1]

interface Head {
  head: Segment[]
  lede: string
}

const root = document.documentElement

/** The final segment takes the large type in the poster. */
function fillHead(h1: HTMLElement, head: Segment[]): void {
  const fill = (span: Element, segments: Segment[]): void => {
    span.textContent = ''
    for (const [text, em] of segments) {
      if (!em) {
        span.append(text)
        continue
      }

      const node = document.createElement('em')
      node.textContent = text
      span.append(node)
    }
  }

  fill(h1.children[0], head.slice(0, -1))
  fill(h1.children[1], head.slice(-1))
  // The layered hero's outline copy of the lead-in.
  fill(h1.children[2], head.slice(0, -1))
}

/**
 * Fit the final phrase into its share of the headline. The type scales
 * linearly, so one measurement gives the answer.
 */
function fitHead(h1: HTMLElement): void {
  const section = h1.parentElement!
  // Measure layout widths, independent of the title's animated scale. In
  // the older variants the phrase fills a grid cell, so measure its text.
  const end = h1.children[1] as HTMLElement
  let width = end.offsetWidth
  if (root.dataset.hero) {
    const range = document.createRange()
    range.selectNodeContents(end)
    width = range.getBoundingClientRect().width
  }

  const current = Number.parseFloat(section.style.getPropertyValue('--shrink')) || 1
  const natural = width / current
  const room = Number.parseFloat(getComputedStyle(section).getPropertyValue('--room')) * h1.offsetWidth
  if (!natural)
    return

  section.style.setProperty('--shrink', String(Math.min(1, Math.floor(room / natural * 1000) / 1000)))
}

export function wireHeadline(): void {
  const h1 = document.querySelector<HTMLElement>('[data-heads]')
  const lede = document.querySelector<HTMLElement>('[data-lede]')
  if (!h1 || !lede)
    return

  const heads: Record<string, Head> = JSON.parse(h1.dataset.heads ?? '{}')
  let shown = root.dataset.look || 'default'

  // enhance.js fires this inside the view transition's update, so the new
  // words are in the same wipe as the new colours.
  document.addEventListener('rox:appearance', () => {
    const look = root.dataset.look || 'default'
    const next = heads[look]
    if (look === shown || !next)
      return

    shown = look
    fillHead(h1, next.head)
    lede.textContent = next.lede
    fitHead(h1)
  })

  // The inline script measured in whatever font had loaded by then.
  const refit = (): void => fitHead(h1)
  window.addEventListener('resize', refit)
  // A switch to one of the pixel faces can load a new font after first paint.
  document.fonts.addEventListener('loadingdone', refit)
  document.fonts.ready.then(refit).catch(() => {})
  refit()
}
