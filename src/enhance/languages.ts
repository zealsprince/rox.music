// The language menu in the header is a bare <details>, which only closes from
// its own summary. Escape, a press outside it and focus moving out of it close
// it too.

export function wireLanguagePickers(): void {
  const pickers = [...document.querySelectorAll<HTMLDetailsElement>('details.lang')]
  if (!pickers.length)
    return

  document.addEventListener('keydown', (event) => {
    if (event.key !== 'Escape')
      return

    for (const picker of pickers.filter(p => p.open)) {
      picker.open = false
      picker.querySelector('summary')?.focus()
    }
  })

  document.addEventListener('pointerdown', (event) => {
    for (const picker of pickers) {
      if (picker.open && !picker.contains(event.target as Node))
        picker.open = false
    }
  })

  // Only when focus lands somewhere else. A click on the menu's own padding
  // moves it to nothing, and that shouldn't close it.
  for (const picker of pickers) {
    picker.addEventListener('focusout', (event) => {
      const next = event.relatedTarget
      if (next instanceof Node && !picker.contains(next))
        picker.open = false
    })
  }
}
