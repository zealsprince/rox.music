// Every `[data-tabs]` list on the page. A panel hears `rox:tab` when it's
// shown or hidden, with `detail.on`, so a section can start and stop its own
// drawing. A panel that leaves hears it once its exit has played out.

import { still } from './active'

const EASE_OUT = 'cubic-bezier(0.2, 0.7, 0.2, 1)'
const EASE_AWAY = 'cubic-bezier(0.3, 0, 0.7, 0.4)'

// Below this the panels aren't stacked in one cell, so a leaving panel would
// sit above the new one and push it down the page.
const stacked = matchMedia('(min-width: 951px)')

export function wireTabs(): void {
  for (const list of document.querySelectorAll<HTMLElement>('[data-tabs]'))
    wireTabList(list)
}

function wireTabList(list: HTMLElement): void {
  const tabs = [...list.querySelectorAll<HTMLButtonElement>('[role="tab"]')]
  const panels = tabs.map(tab => document.getElementById(tab.getAttribute('aria-controls') ?? ''))

  // Whether each panel's figure was last told it's on. Tracked apart from
  // `current` so a panel picked again mid-exit isn't told twice.
  const told = panels.map(() => false)
  const motion = new Map<HTMLElement, Animation[]>()

  let index = 0

  const tell = (i: number, on: boolean): void => {
    if (told[i] === on)
      return

    told[i] = on
    panels[i]?.dispatchEvent(new CustomEvent('rox:tab', { detail: { on } }))
  }

  // Ends whatever a panel still has moving. One that was cut off mid-exit
  // is told it's off here, since its own exit never finished to say so.
  const stop = (i: number): void => {
    const panel = panels[i]
    if (!panel)
      return

    for (const animation of motion.get(panel) ?? [])
      animation.cancel()

    motion.delete(panel)
    panel.classList.remove('leaving')

    if (!panel.classList.contains('current'))
      tell(i, false)
  }

  const keep = (panel: HTMLElement, animation: Animation): Animation => {
    motion.set(panel, [...(motion.get(panel) ?? []), animation])
    return animation
  }

  // ── The underline ──

  // One bar under the row that slides to the chosen tab. It lives on the row
  // itself, so a row that scrolls sideways carries it along.
  function ink(): void {
    const tab = tabs[index]
    list.style.setProperty('--ink-x', `${tab.offsetLeft}px`)
    list.style.setProperty('--ink-w', `${tab.offsetWidth}px`)
    list.dataset.ink = ''
  }

  // ── The fade ──

  // Names the sides of a scrolling row that have tabs past them, for the
  // fade in app.scss. The pixel of slack is for fractional scroll positions.
  function fade(): void {
    const start = list.scrollLeft > 1
    const end = list.scrollLeft + list.clientWidth < list.scrollWidth - 1
    const more = [start && 'start', end && 'end'].filter(Boolean).join(' ')

    if (more)
      list.dataset.more = more
    else
      delete list.dataset.more
  }

  const measure = (): void => {
    ink()
    fade()
  }

  const watcher = new ResizeObserver(measure)
  watcher.observe(list)
  for (const tab of tabs)
    watcher.observe(tab)

  list.addEventListener('scroll', fade, { passive: true })

  // ── Panels ──

  function leave(i: number, dir: number, diffuse: boolean): void {
    const panel = panels[i]
    if (!panel)
      return

    if (still.matches || !stacked.matches) {
      stop(i)
      return
    }

    // The words and figure that were still arriving keep going under the
    // fade, so a quick second click doesn't snap them into place first.
    panel.classList.add('leaving')
    const exit = keep(panel, diffuse
      ? panel.animate(
          { opacity: [getComputedStyle(panel).opacity, '0'] },
          { duration: 260, easing: 'ease-out', fill: 'forwards' },
        )
      : panel.animate(
          [
            { opacity: 1, transform: 'none' },
            { opacity: 0.25, offset: 0.45 },
            { opacity: 0, transform: `translateX(${dir * -28}px)` },
          ],
          { duration: 140, easing: EASE_AWAY, fill: 'forwards' },
        ))

    exit.finished.then(() => stop(i)).catch(() => {
      // Cancelled: the reader came straight back to this panel.
    })
  }

  function enter(panel: HTMLElement, dir: number, diffuse: boolean, opacity: string): void {
    if (still.matches)
      return

    // Diffuse's glass and shadows extend beyond the figure. Fade the whole
    // panel so those edges remain visible throughout the transition.
    if (diffuse) {
      keep(panel, panel.animate(
        { opacity: [opacity, '1'] },
        { duration: 380, easing: 'ease-in-out' },
      ))
      return
    }

    // The story's lines come in one after another from the side the reader
    // moved toward. The figure follows a beat behind, wiped in from the same
    // side, and anything under it after that.
    let delay = 110
    for (const part of panel.children) {
      if (!(part instanceof HTMLElement))
        continue

      if (part.classList.contains('story')) {
        let step = 0
        for (const line of part.children) {
          keep(panel, line.animate(
            { opacity: [0, 1], transform: [`translateX(${dir * 36}px)`, 'none'] },
            { duration: 340, delay: delay + step * 35, easing: EASE_OUT, fill: 'backwards' },
          ))
          step = Math.min(step + 1, 5)
        }
        continue
      }

      const from = dir > 0 ? 'inset(0 0 0 100%)' : 'inset(0 100% 0 0)'
      keep(panel, part.animate(
        { opacity: [0, 1], clipPath: [from, 'inset(0 0 0 0)'], transform: [`translateX(${dir * 14}px)`, 'none'] },
        { duration: 400, delay: delay + 40, easing: EASE_OUT, fill: 'backwards' },
      ))
      delay += 70
    }
  }

  function select(next: number, focus: boolean, first = false): void {
    const prev = index
    if (!first && next === prev) {
      if (focus)
        tabs[next].focus()
      return
    }

    const dir = Math.sign(next - prev)
    const diffuse = document.documentElement.dataset.look === 'diffuse'
    const incoming = panels[next]
    const opacity = diffuse && incoming?.classList.contains('leaving') ? getComputedStyle(incoming).opacity : '0'
    index = next

    tabs.forEach((tab, i) => {
      const on = i === next
      tab.setAttribute('aria-selected', String(on))
      tab.tabIndex = on ? 0 : -1

      const panel = panels[i]
      if (!panel)
        return

      panel.classList.toggle('current', on)
      panel.toggleAttribute('inert', !on)

      // Anything still moving from an earlier switch ends now, so a run of
      // fast clicks never leaves two panels up or one caught half faded.
      if (i !== prev || on)
        stop(i)
    })

    if (first) {
      panels.forEach((_, i) => {
        told[i] = i !== next
        tell(i, i === next)
      })
    }
    else {
      leave(prev, dir, diffuse)

      if (incoming)
        enter(incoming, dir, diffuse, opacity)

      tell(next, true)
    }

    measure()

    if (focus)
      tabs[next].focus()

    // Brings the chosen tab into a row that scrolls sideways. scrollIntoView
    // would move the page as well, on load included.
    const tab = tabs[next]
    // The row is the tabs' offset parent, so offsetLeft is already in its frame.
    const from = tab.offsetLeft
    // It lands clear of the fade, with the tab before it showing through.
    const clear = Number.parseFloat(getComputedStyle(list).getPropertyValue('--tab-fade')) || 24
    if (!first && (from < list.scrollLeft || from + tab.offsetWidth > list.scrollLeft + list.clientWidth))
      list.scrollTo({ left: from - clear, behavior: still.matches ? 'auto' : 'smooth' })
  }

  tabs.forEach((tab, i) => {
    tab.addEventListener('click', () => select(i, false))
    tab.addEventListener('keydown', (event) => {
      const last = tabs.length - 1
      const next = { ArrowLeft: i ? i - 1 : last, ArrowRight: i === last ? 0 : i + 1, Home: 0, End: last }[event.key]
      if (next === undefined)
        return

      event.preventDefault()
      select(next, true)
    })
  })

  select(0, false, true)

  // A workspace can bring its own display face, which changes every tab's width.
  void document.fonts.ready.then(measure)
  document.addEventListener('rox:appearance', () => void document.fonts.ready.then(measure))
}
