// The benchmark fills once. The queue keeps its place between visits.
export function wireCollection(): void {
  const table = document.querySelector('#library table')
  const queue = document.querySelector('#sources')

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
    let visible = false
    const update = (): void => {
      queue.classList.toggle('playing', visible && !document.hidden)
    }

    new IntersectionObserver(([entry]) => {
      visible = entry.isIntersecting
      update()
    }).observe(queue)
    document.addEventListener('visibilitychange', update)
  }
}
