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

// Apply a whole round of changes before measuring again. Reading the
// layout between individual style writes would reflow the page for each
// heading, on every step of the fit.
function fit(headings: HTMLElement[]): void {
  for (const heading of headings) {
    heading.style.maxWidth = ''
    heading.style.fontSize = ''
  }

  let narrow: { heading: HTMLElement, width: number }[] = []
  let shrink: { heading: HTMLElement, width: number, size: number }[] = []
  for (const heading of headings) {
    if (!heading.offsetParent)
      continue

    const count = lines(heading)
    if (count === 1) {
      const range = document.createRange()
      range.selectNodeContents(heading)
      narrow.push({ heading, width: range.getBoundingClientRect().width })
    }
    else if (count > 2) {
      const size = Number.parseFloat(getComputedStyle(heading).fontSize)
      shrink.push({ heading, width: heading.getBoundingClientRect().width, size })
    }
  }

  // Narrow a short line until it wraps. Pin a long heading's width while
  // reducing its type, since a width set in ems would shrink with it.
  for (const share of [0.62, 0.72, 0.82, 0.92]) {
    if (!narrow.length)
      break
    for (const { heading, width } of narrow)
      heading.style.maxWidth = `${Math.ceil(width * share)}px`
    narrow = narrow.filter(({ heading }) => lines(heading) !== 2)
  }
  for (const { heading } of narrow)
    heading.style.maxWidth = ''

  for (const { heading, width } of shrink)
    heading.style.maxWidth = `${width}px`
  for (let scale = 0.95; shrink.length && scale >= 0.6; scale -= 0.05) {
    for (const { heading, size } of shrink)
      heading.style.fontSize = `${size * scale}px`
    shrink = shrink.filter(({ heading }) => lines(heading) > 2)
  }
}

export function wireTwoLines(): void {
  const headings = [...document.querySelectorAll<HTMLElement>('.tab-pane')]
    .map(pane => pane.querySelector<HTMLElement>('h2'))
    .filter(heading => heading !== null)
  if (!headings.length)
    return

  // Several workspaces share the same display face. Reuse the fit until
  // the available space, visible panes or loaded font metrics change.
  const fits = new Map<string, { maxWidth: string, fontSize: string }[]>()
  function refit(): void {
    const face = getComputedStyle(document.documentElement).getPropertyValue('--font-display')
    const saved = fits.get(face)
    if (saved) {
      headings.forEach(({ style }, i) => Object.assign(style, saved[i]))
      return
    }
    fit(headings)
    fits.set(face, headings.map(({ style }) => ({ maxWidth: style.maxWidth, fontSize: style.fontSize })))
  }

  let frame = 0
  const invalidate = (): void => {
    fits.clear()
    cancelAnimationFrame(frame)
    frame = requestAnimationFrame(refit)
  }

  refit()
  window.addEventListener('resize', invalidate)
  document.fonts.addEventListener('loadingdone', invalidate)
  document.addEventListener('rox:appearance', refit)

  // At phone widths only the open pane has a box.
  for (const pane of document.querySelectorAll('.tab-pane')) {
    pane.addEventListener('rox:tab', () => {
      if (!matchMedia('(min-width: 951px)').matches)
        invalidate()
    })
  }
}
