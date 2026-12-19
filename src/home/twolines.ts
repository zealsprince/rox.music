// Every tab's heading takes two lines, whatever the language or the
// workspace's font, so a row of tabs reads as one set and the panel doesn't
// jump between them.

/** How many lines the heading's text sits on. */
function lines(heading: HTMLElement): number {
  const range = document.createRange()
  range.selectNodeContents(heading)

  const tops: number[] = []
  for (const rect of range.getClientRects()) {
    if (rect.width > 1 && !tops.some(top => Math.abs(top - rect.top) < rect.height / 2))
      tops.push(rect.top)
  }

  return tops.length
}

function fit(heading: HTMLElement): void {
  heading.style.maxWidth = ''
  heading.style.fontSize = ''

  // A pane that isn't on show at phone widths has no box to measure.
  if (!heading.offsetParent)
    return

  const count = lines(heading)
  if (count === 2 || count === 0)
    return

  // One line: narrow the heading until it breaks. The stylesheet's
  // `text-wrap: balance` evens out the two halves.
  if (count === 1) {
    const range = document.createRange()
    range.selectNodeContents(heading)
    const width = range.getBoundingClientRect().width

    for (const share of [0.62, 0.72, 0.82, 0.92]) {
      heading.style.maxWidth = `${Math.ceil(width * share)}px`
      if (lines(heading) === 2)
        return
    }

    // A single unbreakable word stays as it is.
    heading.style.maxWidth = ''
    return
  }

  // Three or more: bring the type down a step at a time. A width limit set
  // in ems would shrink with it, so the box is pinned first.
  const size = Number.parseFloat(getComputedStyle(heading).fontSize)
  heading.style.maxWidth = `${heading.getBoundingClientRect().width}px`

  for (let scale = 0.95; scale >= 0.6; scale -= 0.05) {
    heading.style.fontSize = `${size * scale}px`
    if (lines(heading) <= 2)
      return
  }
}

export function wireTwoLines(): void {
  const headings = [...document.querySelectorAll<HTMLElement>('.tab-pane')]
    .map(pane => pane.querySelector<HTMLElement>('h2'))
    .filter(heading => heading !== null)
  if (!headings.length)
    return

  const refit = (): void => headings.forEach(fit)

  let frame = 0
  const soon = (): void => {
    cancelAnimationFrame(frame)
    frame = requestAnimationFrame(refit)
  }

  refit()
  window.addEventListener('resize', soon)

  // A workspace can bring its own display face, which loads after the switch.
  document.addEventListener('rox:appearance', () => {
    refit()
    void document.fonts.ready.then(refit)
  })
  void document.fonts.ready.then(refit)

  // At phone widths only the open pane has a box, so each is fitted as it opens.
  for (const pane of document.querySelectorAll('.tab-pane'))
    pane.addEventListener('rox:tab', soon)
}
