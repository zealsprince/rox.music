// A look's slow motion (Diffuse's drifting fields, Phosphor's caret) waits
// while its section is out of the window: looks.scss pauses it on a section
// marked `data-idle`, which this sets.
//
// Phosphor and Critters set their headings in a pixel face, so the page above
// the reader grows or shrinks when the look changes to or from one of them.
// The block the reader was looking at is put back where it was.
function wirePause(): void {
  const sections = document.querySelectorAll<HTMLElement>('main > section')
  if (!sections.length || !('IntersectionObserver' in window))
    return

  const watch = new IntersectionObserver((entries) => {
    for (const entry of entries)
      entry.target.toggleAttribute('data-idle', !entry.isIntersecting)
  })

  for (const section of sections)
    watch.observe(section)
}

function wireAnchor(): void {
  let anchor: HTMLElement | null = null
  let top = 0

  // Layout position in the document, which a transform doesn't move.
  const layoutTop = (el: HTMLElement): number => {
    let y = 0
    for (let e: HTMLElement | null = el; e; e = e.offsetParent as HTMLElement | null)
      y += e.offsetTop
    return y
  }

  // The block under the upper middle of the window. Mid view transition the
  // hit is the root, so the last anchor stands.
  const mark = (): void => {
    const hit = document.elementFromPoint(innerWidth / 2, innerHeight * 0.4)
    anchor = hit?.closest<HTMLElement>('h2, h3, h4, p, figure, li, article, .tab-row, section > *') ?? anchor
    top = anchor ? layoutTop(anchor) - scrollY : 0
  }

  const restore = (): void => {
    if (!scrollY || !anchor?.isConnected)
      return

    const drift = layoutTop(anchor) - scrollY - top
    if (Math.abs(drift) >= 1)
      window.scrollBy({ top: drift, behavior: 'instant' })
  }

  let timer = 0
  window.addEventListener('scroll', () => {
    clearTimeout(timer)
    timer = window.setTimeout(mark, 120)
  }, { passive: true })
  mark()

  // Put back at once, inside the view transition's update so its new
  // snapshot is already in place. After that the page keeps settling: the
  // headings refit and a new face loads. While it does, every change in the
  // page's height puts the anchor back again.
  const main = document.querySelector('main')
  let until = 0

  const settle = new ResizeObserver(() => {
    if (performance.now() < until)
      restore()
  })

  if (main)
    settle.observe(main)

  document.addEventListener('rox:appearance', () => {
    until = performance.now() + 1200
    restore()

    void document.fonts.ready.then(() => requestAnimationFrame(() => {
      restore()
      mark()
    }))
  })
}

export function wireFlair(): void {
  wirePause()
  wireAnchor()
}
