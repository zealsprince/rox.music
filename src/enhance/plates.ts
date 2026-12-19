// The line layer numbers each plate with a CSS counter, and CSS can't count
// ahead to the last one. The total comes from here, and without the script a
// plate shows its number alone.

export function wirePlates(): void {
  const main = document.querySelector('main')
  if (!main)
    return

  // The home page's hero has no number, so it isn't in the count either.
  const count = main.querySelectorAll('section:not(section section, #top)').length
  main.style.setProperty('--plates', `" / ${String(count).padStart(2, '0')}"`)
}
