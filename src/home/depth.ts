// The Canvas tab's figure. Its items move on CSS animations, and this only
// decides when they run: while the tab is shown and the figure is on screen.

import { still, whileActive } from './active'

export function wireDepth(): void {
  const figure = document.querySelector<HTMLElement>('[data-depth]')
  if (!figure)
    return

  const sight = whileActive(figure, update)

  function update(): void {
    figure!.classList.toggle('live', sight.active && !still.matches)
  }

  still.addEventListener('change', update)
}
