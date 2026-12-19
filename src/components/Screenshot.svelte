<script lang="ts">
  import type { ScreenshotManifest } from '$data/images'
  import { base } from '$app/paths'
  import manifest from '$data/screenshots.generated.json'

  interface Props {
    /** Matches a key in the generated manifest. */
    id: string
    alt: string
    sizes?: string
    priority?: boolean
    /** Fetch with the page but at normal priority. */
    eager?: boolean
    /** The source shot is light rather than dark. */
    lightSource?: boolean
  }

  const {
    id,
    alt,
    sizes = '100vw',
    priority = false,
    eager = false,
    lightSource = false,
  }: Props = $props()

  const entry = $derived.by(() => {
    const found = (manifest as ScreenshotManifest)[id]
    if (!found)
      throw new Error(`no screenshot "${id}" in the manifest, run: npm run images`)
    return found
  })

  const set = (prefix: string, ext: string): string =>
    entry.widths.map(w => `${base}${prefix}-${w}.${ext} ${w}w`).join(', ')

  const fallbackWidth = $derived(entry.widths[entry.widths.length - 1])
</script>

<!--
  The browser takes the first source whose media and type both match, hence
  light-avif, light-webp, dark-avif, dark-webp. A manual theme toggle cannot
  re-run a media query, so enhance.js rewrites `media` on the [data-light]
  sources.
-->
<!-- Capped at the widest file, so a wide window never upscales the capture. -->
<picture style:max-width="{fallbackWidth}px">
  {#if entry.lightPath}
    <source
      data-light
      media="(prefers-color-scheme: light)"
      srcset={set(entry.lightPath, 'avif')}
      {sizes}
      type="image/avif"
    />
    <source
      data-light
      media="(prefers-color-scheme: light)"
      srcset={set(entry.lightPath, 'webp')}
      {sizes}
      type="image/webp"
    />
  {/if}
  <source srcset={set(entry.path, 'avif')} {sizes} type="image/avif" />
  <source srcset={set(entry.path, 'webp')} {sizes} type="image/webp" />
  <img
    src="{base}{entry.path}-{fallbackWidth}.webp"
    {sizes}
    {alt}
    width={entry.width}
    height={entry.height}
    class:matted={!entry.lightPath && !lightSource}
    class:matted-light={!entry.lightPath && lightSource}
    loading={priority || eager ? 'eager' : 'lazy'}
    fetchpriority={priority ? 'high' : 'auto'}
    decoding={priority ? 'sync' : 'async'}
  />
</picture>

<style>
  picture,
  img {
    display: block;
    width: 100%;
    height: auto;
  }

  img {
    border: var(--hairline) solid var(--border);
    border-radius: var(--radius);
    background: var(--bg-panel);
  }

  :global(html.light) .matted {
    padding: 0.6rem;
    background: #1c1c1c;
    border-color: #2a2a2a;
  }

  :global(html.dark) .matted-light {
    padding: 0.6rem;
    background: #e3e3e3;
    border-color: #d5d5d5;
  }
</style>
