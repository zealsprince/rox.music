// When a figure can be seen: its tab pane is showing, it's on screen and the
// page is visible. Figures that animate start and stop on this, and read the
// shared reduced-motion query for whether they move at all.

export const still = matchMedia('(prefers-reduced-motion: reduce)')

export interface Sight {
  // The enclosing tab pane is showing, or there is none.
  readonly shown: boolean
  // The element is on screen, within the margin.
  readonly visible: boolean
  // Both, and the page is visible.
  readonly active: boolean
}

// Calls `change` whenever any of the three may have changed, never at the
// start. The element counts as off screen until the observer first reports.
export function whileActive(el: HTMLElement, change: () => void, margin = '0px'): Sight {
  const pane = el.closest<HTMLElement>('.tab-pane')

  // The tab row has already run by now, so the pane's starting state is read
  // from its class rather than waited for.
  let shown = !pane || pane.classList.contains('current')
  let visible = false

  pane?.addEventListener('rox:tab', (event) => {
    shown = (event as CustomEvent<{ on: boolean }>).detail.on
    change()
  })

  new IntersectionObserver((entries) => {
    visible = entries.some(entry => entry.isIntersecting)
    change()
  }, { rootMargin: margin }).observe(el)

  document.addEventListener('visibilitychange', change)

  return {
    get shown() {
      return shown
    },
    get visible() {
      return visible
    },
    get active() {
      return shown && visible && !document.hidden
    },
  }
}
