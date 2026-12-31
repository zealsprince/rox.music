// The queue keeps its place between visits.

import { whileActive } from './active'

export function wireCollection(): void {
  const queue = document.querySelector<HTMLElement>('#sources')

  if (queue) {
    const sight = whileActive(queue, () => {
      queue.classList.toggle('playing', sight.active)
    })
  }
}
