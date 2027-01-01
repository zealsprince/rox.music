// The benchmark panels are complete without this: radios pick the system, the
// library and the figure, and CSS shows the matching view. This opens them on
// the visitor's own system, lets a second press on a figure return to the
// whole table, and plays the figures in when they come on screen and again
// when they come back from the notes on how they were measured.

const still = matchMedia('(prefers-reduced-motion: reduce)').matches

/** Counts a tile's figure up to the value the server rendered into it. */
function countUp(figure: HTMLElement): void {
  const final = figure.dataset.final ?? figure.textContent ?? ''
  const to = Number(figure.dataset.count)
  const digits = Number(figure.dataset.digits)

  figure.dataset.final = final

  const format = new Intl.NumberFormat(document.documentElement.lang || 'en', {
    minimumFractionDigits: digits,
    maximumFractionDigits: digits,
  })
  const start = performance.now()

  const step = (now: number): void => {
    const progress = Math.min(1, (now - start) / 620)

    // The last frame puts back the server's own text, so rounding here can't
    // leave a figure that disagrees with the table beside it.
    figure.textContent = progress < 1 ? format.format(to * (1 - (1 - progress) ** 3)) : final

    if (progress < 1)
      requestAnimationFrame(step)
  }

  requestAnimationFrame(step)
}

function play(stack: HTMLElement): void {
  if (still)
    return

  for (const figure of stack.querySelectorAll<HTMLElement>('[data-count]')) {
    if (getComputedStyle(figure).visibility !== 'hidden')
      countUp(figure)
  }
}

/** Lands the tiles and counts their figures up. After it a switch only changes the numbers. */
function land(stack: HTMLElement): void {
  stack.classList.remove('bench-seen', 'bench-landed')
  void stack.offsetWidth
  stack.classList.add('bench-seen')
  play(stack)
  setTimeout(() => stack.classList.add('bench-landed'), 1400)
}

function wire(root: HTMLElement): void {
  const stacks = [...root.querySelectorAll<HTMLElement>('.bench-stack')]

  // A stack plays once, when a third of it is on screen.
  const sight = new IntersectionObserver((entries) => {
    for (const entry of entries) {
      if (entry.intersectionRatio < 0.3)
        continue

      const stack = entry.target as HTMLElement

      sight.unobserve(stack)
      land(stack)
    }
  }, { threshold: 0.3 })

  for (const stack of stacks)
    sight.observe(stack)

  root.addEventListener('change', ({ target }) => {
    if (!(target instanceof HTMLInputElement) || !target.name.startsWith('bench-'))
      return

    const tiles = (stack: HTMLElement) => stack.querySelector('[data-count]') !== null

    // The notes on how it was measured take the tiles' place. When the
    // tiles come back they land again.
    if (target.name === 'bench-how') {
      if (!target.checked)
        stacks.filter(tiles).forEach(land)

      return
    }

    // Picking a figure changes the chart and nothing in the tiles.
    const figure = target.name === 'bench-metric'

    // A switch pressed while the notes are up goes back to the tiles.
    const notes = root.querySelector<HTMLInputElement>('input[name="bench-how"]')
    const back = !figure && notes?.checked === true

    if (back)
      notes.checked = false

    // Dropping the class and putting it back restarts the bars' animation in
    // the view that just came up.
    for (const stack of stacks) {
      if (back && tiles(stack)) {
        land(stack)
        continue
      }

      if (!stack.classList.contains('bench-seen') || (figure && !stack.querySelector('[data-metric]')))
        continue

      stack.classList.remove('bench-seen')
      void stack.offsetWidth
      stack.classList.add('bench-seen')
      play(stack)
    }
  })

  // A radio can't be unchecked, so a second press on the picked figure's tile
  // goes back to the whole table here.
  root.addEventListener('click', (event) => {
    const tile = (event.target as Element).closest<HTMLLabelElement>('label[data-tile]')
    const radio = tile && document.getElementById(tile.htmlFor)
    const all = root.querySelector<HTMLInputElement>('input[name="bench-metric"][value="all"]')

    if (!(radio instanceof HTMLInputElement) || !radio.checked || !all)
      return

    event.preventDefault()
    all.checked = true
    all.dispatchEvent(new Event('change', { bubbles: true }))
  })
}

/** `platform` is the visitor's system, or null where it isn't one with a table. */
export function wireBenchmarks(platform: string | null): void {
  for (const root of document.querySelectorAll<HTMLElement>('[data-bench]')) {
    const own = root.querySelector<HTMLInputElement>(`input[name="bench-system"][value="${platform}"]`)

    if (own)
      own.checked = true

    wire(root)
  }
}
