// The appearance bar's hover card over each colour chip, and the large view
// that opens from the workspace name.

interface Look {
  id: string
  name: string
  line: string
  blurb: string
  alt: string
}

const WIDTHS = [640, 1024, 1416]

const root = document.documentElement

const theme = (): string => root.classList.contains('light') ? 'light' : 'dark'

const pad = (n: number): string => String(n).padStart(2, '0')

/**
 * Shows the image for `key` in `frame`, building it the first time. The one on
 * show stays until the new one has loaded, so stepping never flashes empty,
 * and every image fetched stays in the frame for the next time.
 */
function reveal(frame: HTMLElement, key: string, build: () => HTMLElement): void {
  let item = [...frame.children].find(child => (child as HTMLElement).dataset.key === key) as HTMLElement | undefined
  if (!item) {
    item = build()
    item.dataset.key = key
    frame.append(item)
  }

  frame.dataset.want = key
  const shown = item

  const swap = (): void => {
    // A later call may have asked for another image while this one loaded.
    if (frame.dataset.want !== key)
      return

    for (const child of frame.children)
      child.classList.toggle('on', child === shown)
  }

  const img = item instanceof HTMLImageElement ? item : item.querySelector('img')
  if (!img || (img.complete && img.naturalWidth)) {
    swap()
    return
  }

  img.addEventListener('load', swap, { once: true })
  img.addEventListener('error', swap, { once: true })
}

// ── Hover card ──

function wirePeek(looks: Look[], shots: string, strip: HTMLElement): void {
  const card = document.querySelector<HTMLElement>('[data-peek]')
  const frame = card?.querySelector<HTMLElement>('[data-peek-shots]')
  const chips = [...strip.querySelectorAll<HTMLButtonElement>('[data-look-pick]')]
  const group = chips[0]?.parentElement
  if (!card || !frame || !group)
    return

  const index = card.querySelector<HTMLElement>('[data-peek-index]')!
  const name = card.querySelector<HTMLElement>('[data-peek-name]')!
  const line = card.querySelector<HTMLElement>('[data-peek-line]')!
  const tag = card.querySelector<HTMLElement>('[data-peek-tag]')!

  let current: HTMLButtonElement | null = null
  let openTimer = 0
  let closeTimer = 0

  const place = (chip: HTMLElement): void => {
    const box = chip.getBoundingClientRect()
    const bar = strip.getBoundingClientRect()
    const centre = box.left + box.width / 2
    const left = Math.min(Math.max(centre - card.offsetWidth / 2, 8), innerWidth - card.offsetWidth - 8)

    card.style.left = `${left}px`
    card.style.bottom = `${innerHeight - bar.top + 10}px`
    card.style.setProperty('--tip', `${centre - left}px`)
  }

  const fill = (chip: HTMLButtonElement): void => {
    const at = chips.indexOf(chip)
    const look = looks[at]
    if (!look)
      return

    card.dataset.look = look.id
    index.textContent = `${pad(at + 1)} / ${pad(looks.length)}`
    name.textContent = look.name
    line.textContent = look.line
    tag.hidden = look.id !== (root.dataset.look || looks[0].id)

    reveal(frame, `${look.id}-${theme()}`, () => {
      const img = document.createElement('img')
      img.alt = ''
      img.decoding = 'async'
      img.width = 1416
      img.height = 876
      img.src = `${shots}${look.id}-${theme()}-640.webp`
      return img
    })
  }

  const show = (chip: HTMLButtonElement): void => {
    clearTimeout(closeTimer)
    current = chip
    fill(chip)

    // A card already open moves at once. A fresh one waits a beat, so a
    // pointer crossing the bar on its way somewhere doesn't flash it.
    if (card.classList.contains('open')) {
      place(chip)
      return
    }

    clearTimeout(openTimer)
    openTimer = window.setTimeout(() => {
      // Placed before it's shown, so it doesn't slide in from the last spot.
      card.style.transition = 'none'
      place(chip)
      void card.offsetWidth
      card.style.transition = ''
      card.classList.add('open')
    }, 90)
  }

  const hide = (delay = 140): void => {
    clearTimeout(openTimer)
    clearTimeout(closeTimer)
    closeTimer = window.setTimeout(() => {
      card.classList.remove('open')
      current = null
    }, delay)
  }

  for (const chip of chips) {
    // Touch has no hover, and a tap's pointerenter would leave the card up.
    chip.addEventListener('pointerenter', (event) => {
      if (event.pointerType !== 'touch')
        show(chip)
    })

    // Only keyboard focus. A click focuses the chip too, and that card would
    // outstay the pointer.
    chip.addEventListener('focus', () => {
      if (chip.matches(':focus-visible'))
        show(chip)
    })
  }

  group.addEventListener('pointerleave', () => hide())
  group.addEventListener('focusout', (event) => {
    if (!group.contains(event.relatedTarget as Node | null))
      hide(0)
  })
  group.addEventListener('keydown', (event) => {
    if (event.key === 'Escape')
      hide(0)
  })

  // A chip clicked under the card, or the theme flipped, changes what it shows.
  document.addEventListener('rox:appearance', () => {
    if (current)
      fill(current)
  })
}

// ── Large view ──

function wireLightbox(looks: Look[], shots: string, choose: (id: string) => void): void {
  const dialog = document.querySelector<HTMLDialogElement>('[data-lightbox]')
  const opener = document.querySelector<HTMLButtonElement>('[data-lightbox-open]')
  const frame = dialog?.querySelector<HTMLElement>('[data-lightbox-shots]')
  const apply = dialog?.querySelector<HTMLButtonElement>('[data-lightbox-apply]')
  const forward = dialog?.querySelector<HTMLButtonElement>('[data-lightbox-step="1"]')
  if (!dialog || !opener || !frame || !apply || !forward || typeof dialog.showModal !== 'function')
    return

  const index = dialog.querySelector<HTMLElement>('[data-lightbox-index]')!
  const name = dialog.querySelector<HTMLElement>('[data-lightbox-name]')!
  const blurb = dialog.querySelector<HTMLElement>('[data-lightbox-blurb]')!
  const words = dialog.querySelector<HTMLElement>('[data-lightbox-words]')!

  // One hidden copy of each workspace's name and description, stacked under
  // the live one. The stack is as tall as the longest at the current width.
  for (const look of looks) {
    const ghost = name.parentElement!.cloneNode(true) as HTMLElement
    ghost.dataset.ghost = ''
    ghost.setAttribute('aria-hidden', 'true')
    for (const el of ghost.querySelectorAll('[id], [data-lightbox-name], [data-lightbox-blurb]')) {
      el.removeAttribute('id')
      el.removeAttribute('data-lightbox-name')
      el.removeAttribute('data-lightbox-blurb')
    }

    ghost.querySelector('h2')!.textContent = look.name
    ghost.querySelector('p')!.textContent = look.blurb
    words.append(ghost)
  }

  let at = 0

  const show = (next: number): void => {
    at = (next + looks.length) % looks.length
    const look = looks[at]
    const inUse = look.id === (root.dataset.look || looks[0].id)

    dialog.dataset.look = look.id
    index.textContent = `${pad(at + 1)} / ${pad(looks.length)}`
    name.textContent = look.name
    blurb.textContent = look.blurb

    // A disabled button can't hold focus, and the browser would drop it on
    // the page behind the dialog.
    if (inUse && document.activeElement === apply)
      forward.focus()
    apply.disabled = inUse

    reveal(frame, `${look.id}-${theme()}`, () => {
      const set = (format: string): string =>
        WIDTHS.map(width => `${shots}${look.id}-${theme()}-${width}.${format} ${width}w`).join(', ')

      const picture = document.createElement('picture')
      const source = document.createElement('source')
      const img = document.createElement('img')
      const sizes = 'min(1416px, 100vw - 24px)'

      source.type = 'image/avif'
      source.srcset = set('avif')
      source.sizes = sizes
      img.srcset = set('webp')
      img.sizes = sizes
      img.src = `${shots}${look.id}-${theme()}-1416.webp`
      img.alt = look.alt
      img.width = 1416
      img.height = 876
      img.decoding = 'async'

      picture.append(source, img)
      return picture
    })
  }

  opener.addEventListener('click', () => {
    const id = root.dataset.look || looks[0].id
    show(Math.max(0, looks.findIndex(look => look.id === id)))
    dialog.showModal()

    // Enter applies a workspace that can be applied. On the one in use the
    // dialog is for looking through the others, so it starts on the step
    // forward rather than on Close, where Enter would end the visit.
    if (apply.disabled)
      forward.focus()
    else
      apply.focus()
  })

  for (const step of dialog.querySelectorAll<HTMLButtonElement>('[data-lightbox-step]'))
    step.addEventListener('click', () => show(at + Number(step.dataset.lightboxStep)))

  dialog.addEventListener('keydown', (event) => {
    if (event.key === 'ArrowLeft' || event.key === 'ArrowRight') {
      event.preventDefault()
      show(at + (event.key === 'ArrowLeft' ? -1 : 1))
    }
  })

  // closedby="any" does this where it's supported. The sheet fills the dialog,
  // so a click landing on the dialog itself is on the backdrop.
  dialog.addEventListener('click', (event) => {
    if (event.target === dialog)
      dialog.close()
  })

  apply.addEventListener('click', () => {
    const id = looks[at].id
    dialog.close()
    choose(id)
  })
}

export function wireWorkspaceViews(choose: (id: string) => void): void {
  const strip = document.querySelector<HTMLElement>('[data-looks]')
  if (!strip)
    return

  const looks: Look[] = JSON.parse(strip.dataset.looks ?? '[]')
  const shots = strip.dataset.shots ?? '/screenshots/'
  if (!looks.length)
    return

  wirePeek(looks, shots, strip)
  wireLightbox(looks, shots, choose)
}
