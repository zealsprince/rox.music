// ── Milkdrop ──

// The Milkdrop tab's figure ships as a still. The live engine, Butterchurn and
// the presets, is its own bundle (src/milkdrop.ts), fetched the first time
// the tab is pointed at, focused or opened. It runs only while the tab is
// open, the frame is on screen and the page is visible, and never under
// reduced motion or without WebGL 2.
//
// The still only shows where the engine won't run. Anywhere it fails after
// that, the figure gets the fallback class and the still comes back.

interface Engine {
  run: (on: boolean) => void
}

type Mount = (root: HTMLElement) => Engine | null

function webgl2(): boolean {
  const gl = document.createElement('canvas').getContext('webgl2')
  gl?.getExtension('WEBGL_lose_context')?.loseContext()

  return gl !== null
}

export function wireMilkdrop(): void {
  const root = document.querySelector<HTMLElement>('[data-milkdrop]')
  const pane = root?.closest<HTMLElement>('.tab-pane')
  const tab = pane && document.getElementById(pane.getAttribute('aria-labelledby') ?? '')
  const url = root?.dataset.engine
  if (!root || !pane || !tab || !url)
    return

  const still = matchMedia('(prefers-reduced-motion: reduce)')

  let shown = pane.classList.contains('current')
  let inView = false
  let requested = false
  let engine: Engine | null = null

  const running = (): boolean => shown && inView && !document.hidden && !still.matches

  function update(): void {
    engine?.run(running())
  }

  function giveUp(): void {
    root!.classList.add('fallback')
  }

  function load(): void {
    if (requested || still.matches)
      return

    requested = true
    if (!webgl2()) {
      giveUp()
      return
    }

    const script = document.createElement('script')
    script.src = url!
    script.async = true
    script.addEventListener('load', () => {
      const mount = (window as unknown as { roxMilkdrop?: Mount }).roxMilkdrop
      engine = mount?.(root!) ?? null
      if (!engine)
        giveUp()
      update()
    })
    script.addEventListener('error', giveUp)
    document.head.append(script)
  }

  // Pointing at the tab is the warning that it's about to open.
  for (const type of ['pointerenter', 'focus', 'pointerdown'])
    tab.addEventListener(type, load, { once: true })

  pane.addEventListener('rox:tab', (event) => {
    shown = (event as CustomEvent<{ on: boolean }>).detail.on
    if (shown)
      load()
    update()
  })

  new IntersectionObserver((entries) => {
    inView = entries.some(entry => entry.isIntersecting)
    update()
  }, { rootMargin: '120px 0px' }).observe(root)

  document.addEventListener('visibilitychange', update)
  still.addEventListener('change', () => {
    if (shown)
      load()
    update()
  })
}
