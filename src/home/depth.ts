// The Canvas tab's figure. Its items move on CSS animations, and this only
// decides when they run: while the tab is shown and the figure is on screen.

export function wireDepth(): void {
  const figure = document.querySelector<HTMLElement>('[data-depth]')
  const pane = figure?.closest<HTMLElement>('.tab-pane')
  if (!figure || matchMedia('(prefers-reduced-motion: reduce)').matches)
    return

  // The tab row has already run by now, so the pane's starting state is read
  // from its class rather than waited for.
  let shown = !pane || pane.classList.contains('current')
  let visible = false

  const update = (): void => {
    figure.classList.toggle('live', shown && visible && !document.hidden)
  }

  pane?.addEventListener('rox:tab', (event) => {
    shown = (event as CustomEvent<{ on: boolean }>).detail.on
    update()
  })

  new IntersectionObserver((entries) => {
    visible = entries.some(entry => entry.isIntersecting)
    update()
  }).observe(figure)

  document.addEventListener('visibilitychange', update)
}
