// The benchmark fills once. The queue keeps its place between visits.

import { whileActive } from './active'

export function wireCollection(): void {
  const table = document.querySelector('#library table')
  const queue = document.querySelector<HTMLElement>('#sources')

  if (table) {
    const once = new IntersectionObserver(([entry]) => {
      if (entry.intersectionRatio < 0.3)
        return

      table.classList.add('measured')
      once.disconnect()
    }, { threshold: 0.3 })
    once.observe(table)
  }

  if (queue) {
    const sight = whileActive(queue, () => {
      queue.classList.toggle('playing', sight.active)
    })
  }
}
