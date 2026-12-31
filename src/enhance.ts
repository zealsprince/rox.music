// Runs on every page. Bundled by scripts/build-enhance.ts to
// static/js/enhance.js.

import { wireBenchmarks } from './enhance/benchmarks'
import { wireFlair } from './enhance/flair'
import { wireLanguagePickers } from './enhance/languages'
import { wireLookShots } from './enhance/lookshots'
import { wireWorkspaceViews } from './enhance/workspaces'

type Theme = 'dark' | 'light'
type PlatformId = 'linux' | 'macos' | 'windows'
type Arch = 'x86_64' | 'aarch64'

const STORAGE_KEY = 'rox-theme'
const LOOK_KEY = 'rox-look'
const LOOK_PARAM = 'workspace'

function currentTheme(): Theme {
  return document.documentElement.classList.contains('dark') ? 'dark' : 'light'
}

/**
 * A `prefers-color-scheme` media query on a <source> ignores the manual toggle.
 * Forcing media to `all` or `not all` makes the browser swap without a reload.
 */
function applyThemeToImages(theme: Theme): void {
  const sources = document.querySelectorAll<HTMLSourceElement>('source[data-light]')
  for (const source of sources)
    source.media = theme === 'light' ? 'all' : 'not all'
}

/**
 * Warms the off-theme half of each themed <picture> by cloning it with its media
 * inverted, so the browser negotiates format and width as it would for the real one.
 */
function warmOffThemeImages(): void {
  const queue = [...document.querySelectorAll<HTMLElement>('picture')]
    .filter(picture => picture.querySelector('source[data-light]'))
  if (!queue.length)
    return

  // Rendered, so the clones actually fetch, but a pixel across and invisible.
  const attic = document.createElement('div')
  attic.setAttribute('aria-hidden', 'true')
  attic.style.cssText
    = 'position:fixed;left:0;top:0;width:1px;height:1px;overflow:hidden;opacity:0;pointer-events:none'
  document.body.append(attic)

  // Read once. A toggle midway would otherwise turn the rest of the queue to the
  // half that's already on screen and cached.
  const wantLight = currentTheme() === 'dark'

  const next = (): void => {
    const picture = queue.shift()
    if (!picture) {
      attic.remove()
      return
    }

    const clone = picture.cloneNode(true) as HTMLElement
    for (const source of clone.querySelectorAll<HTMLSourceElement>('source[data-light]'))
      source.media = wantLight ? 'all' : 'not all'

    const img = clone.querySelector('img')
    if (!img) {
      next()
      return
    }

    // Empty alt so a screen reader doesn't read a second copy of the real image.
    img.loading = 'eager'
    img.removeAttribute('fetchpriority')
    img.alt = ''
    img.addEventListener('load', next, { once: true })
    img.addEventListener('error', next, { once: true })
    attic.append(clone)
  }

  next()
}

function whenIdle(run: () => void): void {
  const start = (): void => {
    if ('requestIdleCallback' in window)
      requestIdleCallback(() => run(), { timeout: 3000 })
    else
      setTimeout(run, 500)
  }

  if (document.readyState === 'complete')
    start()
  else
    window.addEventListener('load', start, { once: true })
}

function store(key: string, value: string): void {
  try {
    localStorage.setItem(key, value)
  }
  catch {
    // Storage throws when blocked, as in some private modes.
  }
}

let wipes = 0

/**
 * Runs a change of look or theme inside a view transition where the browser
 * has them, which app.scss draws as a diagonal wipe. home.js listens for the
 * event to swap its capture.
 */
function changeAppearance(change: () => void | false): void {
  const run = (): void => {
    if (change() === false)
      return
    document.dispatchEvent(new CustomEvent('rox:appearance'))
  }

  // An active WebGL lens blends its own frames, and the wipe's snapshot of the
  // old page would cover them. `lens-live` lifts the lens out of the snapshot,
  // above everything else on the page, so an open dialog goes without the wipe.
  const lens = document.querySelector('.tab-pane.current [data-glass].lit')?.getBoundingClientRect()
  const blending = lens && lens.top < innerHeight && lens.bottom > 0
  const covered = blending && document.querySelector('dialog[open]')
  if (covered || !document.startViewTransition || matchMedia('(prefers-reduced-motion: reduce)').matches) {
    run()
    return
  }

  document.documentElement.classList.toggle('lens-live', Boolean(blending))

  // A quick second change cuts the first wipe short. Only the latest one may
  // take the class off.
  const wipe = ++wipes
  void document.startViewTransition(run).finished.finally(() => {
    if (wipe === wipes)
      document.documentElement.classList.remove('lens-live')
  })
}

/** Asks the hero's player to fetch and decode a capture before it's chosen. */
function prepare(look: string, light: boolean): void {
  document.dispatchEvent(new CustomEvent('rox:prepare', { detail: { look, light } }))
}

// A brief dwell avoids downloading every capture when crossing the bar.
let dwell = 0
function onIntent(button: HTMLButtonElement, run: () => void): void {
  const cancel = (): void => clearTimeout(dwell)

  button.addEventListener('pointerenter', () => {
    cancel()
    dwell = window.setTimeout(run, 85)
  })
  button.addEventListener('pointerleave', cancel)
  button.addEventListener('click', cancel)
  button.addEventListener('focus', () => {
    if (button.matches(':focus-visible'))
      run()
  })
}

function applyTheme(theme: Theme): void {
  const root = document.documentElement
  root.classList.toggle('dark', theme === 'dark')
  root.classList.toggle('light', theme === 'light')
  applyThemeToImages(theme)
  store(STORAGE_KEY, theme)
}

function wireThemeToggle(): void {
  const buttons = document.querySelectorAll<HTMLButtonElement>('.theme-toggle')
  const root = document.documentElement

  for (const button of buttons) {
    onIntent(button, () => prepare(root.dataset.look || 'default', currentTheme() === 'dark'))
    button.addEventListener('click', () => {
      changeAppearance(() => applyTheme(currentTheme() === 'dark' ? 'light' : 'dark'))
    })
  }
}

/**
 * The appearance bar's workspace swatches. The choice is the `data-look` on
 * <html>, which tokens.scss turns into the page's colours. It's stored, and
 * app.html's inline script puts it back before first paint.
 */
function wireLooks(): ((id: string) => void) | null {
  const picks = [...document.querySelectorAll<HTMLButtonElement>('[data-look-pick]')]
  if (!picks.length)
    return null

  const root = document.documentElement
  const name = document.querySelector<HTMLElement>('[data-look-name]')
  const ids = picks.map(pick => pick.dataset.look ?? '')
  const previews = document.querySelectorAll<HTMLButtonElement>('[data-preview-look]')

  const mark = (): void => {
    // A stored id from a workspace that no longer ships falls back to the first.
    if (!ids.includes(root.dataset.look ?? ''))
      root.dataset.look = ids[0]

    for (const preview of previews)
      preview.setAttribute('aria-pressed', String(preview.dataset.previewLook === root.dataset.look))

    for (const pick of picks) {
      const on = pick.dataset.look === root.dataset.look
      pick.setAttribute('aria-pressed', String(on))
      if (on && name)
        name.textContent = pick.dataset.lookPick ?? ''
    }
  }

  // A link can name a workspace: /?workspace=foobar. app.html has already put it on
  // the page. It's kept like a pick from the bar and taken off the address, so
  // a reload can't undo a pick made after it.
  const address = new URL(location.href)
  const asked = address.searchParams.get(LOOK_PARAM)

  if (asked !== null) {
    if (ids.includes(asked))
      store(LOOK_KEY, asked)

    address.searchParams.delete(LOOK_PARAM)
    history.replaceState(history.state, '', address)
  }

  let selected = ids.includes(root.dataset.look ?? '') ? root.dataset.look! : ids[0]

  const choose = (id: string): void => {
    if (id === selected)
      return

    // Arrow presses may arrive while the previous view transition is
    // waiting to apply. Step from the most recent choice in that case.
    selected = id
    prepare(id, currentTheme() === 'light')
    changeAppearance(() => {
      if (id !== selected)
        return false

      root.dataset.look = id
      store(LOOK_KEY, id)
      mark()
    })
  }

  function wireChoice(button: HTMLButtonElement, target: () => string): void {
    onIntent(button, () => prepare(target(), currentTheme() === 'light'))
    button.addEventListener('click', () => choose(target()))
  }

  for (const pick of picks)
    wireChoice(pick, () => pick.dataset.look ?? ids[0])

  for (const preview of previews) {
    preview.disabled = false
    preview.addEventListener('click', () => {
      const id = preview.dataset.previewLook ?? ''
      if (ids.includes(id))
        choose(id)
    })
  }

  for (const step of document.querySelectorAll<HTMLButtonElement>('[data-look-step]')) {
    wireChoice(step, () => {
      const at = ids.indexOf(selected)
      return ids[(at + Number(step.dataset.lookStep) + ids.length) % ids.length]
    })
  }

  // Shuffle draws its next workspace before the click, so hovering it can
  // fetch that capture like any other choice. A pick made elsewhere can land
  // on the drawn one, which then draws again.
  const draw = (): string => {
    // A nonzero step gives each other workspace an equal chance.
    const step = 1 + Math.floor(Math.random() * (ids.length - 1))
    return ids[(ids.indexOf(selected) + step) % ids.length]
  }

  let upcoming = draw()
  const shuffle = document.querySelector<HTMLButtonElement>('[data-look-shuffle]')

  if (shuffle) {
    wireChoice(shuffle, () => {
      if (upcoming === selected)
        upcoming = draw()
      return upcoming
    })

    // The pointer is still on the button, so no new hover will ask for the
    // next one.
    shuffle.addEventListener('click', () => {
      upcoming = draw()
      prepare(upcoming, currentTheme() === 'light')
    })
  }

  mark()
  return choose
}

function detectPlatform(): PlatformId | null {
  const ua = navigator.userAgent
  // Mobile goes first: Android UAs carry "Linux" and iOS ones carry "Mac OS X".
  if (/Android|iPhone|iPad|iPod/i.test(ua))
    return null
  if (/Win/i.test(ua))
    return 'windows'
  if (/Mac/i.test(ua))
    return 'macos'
  if (/Linux|X11|CrOS/i.test(ua))
    return 'linux'
  return null
}

interface UserAgentData {
  getHighEntropyValues: (hints: string[]) => Promise<{ architecture?: string, bitness?: string }>
}

/**
 * Null where the browser doesn't say. Chromium reports x86_64 in every desktop
 * user agent string, on ARM too, so its client hints are asked first.
 */
async function detectArch(): Promise<Arch | 'other' | null> {
  const hints = (navigator as Navigator & { userAgentData?: UserAgentData }).userAgentData
  if (hints) {
    try {
      const { architecture, bitness } = await hints.getHighEntropyValues(['architecture', 'bitness'])
      if (architecture === 'arm')
        return bitness === '32' ? 'other' : 'aarch64'

      return architecture === 'x86' ? 'x86_64' : null
    }
    catch {
      return null
    }
  }

  if (/aarch64|arm64/i.test(navigator.userAgent))
    return 'aarch64'

  return /armv\d/i.test(navigator.userAgent) ? 'other' : null
}

async function markPlatform(): Promise<void> {
  const platform = detectPlatform()
  if (!platform)
    return

  document.documentElement.dataset.platform = platform
  const arch = await detectArch()

  // The download page opens on the ARM builds for an ARM visitor.
  const tab = document.getElementById('arch-aarch64')
  if (arch === 'aarch64' && tab instanceof HTMLInputElement)
    tab.checked = true

  // The label template is a whole translated sentence with `%s` for the name,
  // since word order differs between languages.
  // DownloadButton keeps its anchors beside the button. The home hero keeps
  // them outside the button's own row, so it falls back to the document.
  // A known architecture with no build leaves the button as it was.
  const selector = `[data-download-asset="${platform}"]${arch ? `[data-download-arch="${arch}"]` : ''}`
  for (const primary of document.querySelectorAll<HTMLAnchorElement>('[data-download-primary]')) {
    const asset = primary.parentElement?.querySelector<HTMLAnchorElement>(selector)
      ?? document.querySelector<HTMLAnchorElement>(selector)
    if (!asset)
      continue

    primary.href = asset.href
    const label = primary.querySelector<HTMLElement>('[data-download-label]')
    const name = asset.dataset.platformLabel
    const template = primary.dataset.downloadTemplate
    if (label && name && template)
      label.textContent = template.replace('%s', name)
  }
}

/**
 * The download page has a set of cards per architecture and channel. A format
 * picked in one is picked in the others, so switching sets keeps it.
 */
function wireFormats(): void {
  document.addEventListener('change', ({ target }) => {
    if (!(target instanceof HTMLInputElement) || !target.dataset.format)
      return

    const platform = target.closest<HTMLElement>('[data-platform-card]')?.dataset.platformCard
    const twins = `[data-platform-card="${platform}"] input[data-format="${target.dataset.format}"]`
    for (const twin of document.querySelectorAll<HTMLInputElement>(twins))
      twin.checked = true
  })
}

/** A hash that names a radio input checks it, which opens a CSS radio tab. */
function openHashTab(): void {
  const id = location.hash.slice(1)
  if (!id)
    return

  const input = document.getElementById(id)
  if (input instanceof HTMLInputElement && input.type === 'radio')
    input.checked = true
}

function main(): void {
  // The CSS for controls that need this script keys off this class.
  document.documentElement.classList.add('js')

  // The inline script in app.html set the stored theme's class, but the images
  // resolved against the OS media query.
  applyThemeToImages(currentTheme())

  wireThemeToggle()
  const choose = wireLooks()
  if (choose)
    wireWorkspaceViews(choose)
  void markPlatform()
  wireBenchmarks(detectPlatform())
  wireFormats()
  wireLookShots()
  wireFlair()
  wireLanguagePickers()
  openHashTab()
  window.addEventListener('hashchange', openHashTab)
  whenIdle(warmOffThemeImages)
}

main()
