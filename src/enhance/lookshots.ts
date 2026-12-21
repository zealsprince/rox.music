// Slices of a workspace capture that follow the workspace picked in the
// appearance bar. LookShot.svelte renders the Default one and the files for
// every workspace. The theme half is left to the [data-light] sources.

interface Files {
  path: string
  light: string
  alt: string
}

const root = document.documentElement

function show(cut: HTMLElement): void {
  const looks = JSON.parse(cut.dataset.lookFiles ?? '{}') as Record<string, Files>
  const files = looks[root.dataset.look ?? ''] ?? looks.default
  const widths = (cut.dataset.widths ?? '').split(' ')
  if (!files || !widths[0])
    return

  const set = (path: string, ext: string): string => widths.map(w => `${path}-${w}.${ext} ${w}w`).join(', ')

  for (const source of cut.querySelectorAll<HTMLSourceElement>('source')) {
    const ext = source.type === 'image/avif' ? 'avif' : 'webp'
    source.srcset = set('light' in source.dataset ? files.light : files.path, ext)
  }

  const img = cut.querySelector('img')
  if (img) {
    img.src = `${files.path}-${widths[1] ?? widths[0]}.webp`
    img.alt = files.alt
  }
}

export function wireLookShots(): void {
  const cuts = [...document.querySelectorAll<HTMLElement>('[data-look-files]')]
  if (!cuts.length)
    return

  const all = (): void => cuts.forEach(show)

  all()
  document.addEventListener('rox:appearance', all)
}
