<script lang="ts" module>
  /** A region of a capture, as fractions of its width and height. */
  export interface Crop {
    x: number
    y: number
    w: number
    h: number
  }

  // A following slice is one size in every workspace, so the box doesn't
  // change shape with it. The style block moves it per workspace, since their
  // panels sit in different spots.
  const FOLLOW_W = 0.6
  const FOLLOW_H = 0.7
</script>

<script lang="ts">
  import type { ScreenshotEntry, ScreenshotManifest } from '$data/images'
  import { base } from '$app/paths'
  import manifest from '$data/screenshots.generated.json'
  import { WORKSPACES } from '$data/workspaces'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    /** A workspace id. Without one the slice follows the workspace picked on the site. */
    look?: string
    /** Required with `look`. A following slice uses its own. */
    crop?: Crop
    /** Required with `look`. A following slice reads each workspace's alt text. */
    alt?: string
    /** The slice's own display width, as a CSS length. */
    width?: string
  }

  const { look, crop, alt, width = '50vw' }: Props = $props()

  const { t } = i18n()

  const shots = manifest as ScreenshotManifest

  // Evergreen's 2x capture is filed under its own id.
  const idOf = (id: string): string => (id === 'evergreen' ? 'evergreen-2x' : id)

  const follow = $derived(!look)
  const entry = $derived(shots[idOf(look ?? 'default')] as ScreenshotEntry)
  const box = $derived(crop ?? { x: 0, y: 0, w: FOLLOW_W, h: FOLLOW_H })

  // The picture is drawn this many times the slice's width, so `sizes` scales up with it.
  const sizes = $derived(`calc(${width} / ${box.w})`)

  const set = (path: string, ext: string): string =>
    entry.widths.map(w => `${base}${path}-${w}.${ext} ${w}w`).join(', ')

  // enhance.js swaps the files and the alt text when the workspace changes.
  const looks = $derived(follow
    ? JSON.stringify(Object.fromEntries(WORKSPACES.map(item => [item.id, {
      path: `${base}${shots[idOf(item.id)].path}`,
      light: `${base}${shots[idOf(item.id)].lightPath}`,
      alt: t(`${item.key}.alt`),
    }])))
    : undefined)

  const altText = $derived(alt ?? t('workspace-default.alt'))

  const style = $derived([
    `--x: ${box.x}`,
    `--y: ${box.y}`,
    `--w: ${box.w}`,
    `--h: ${box.h}`,
    `aspect-ratio: ${Math.round(entry.width * box.w)} / ${Math.round(entry.height * box.h)}`,
  ].join('; '))
</script>

<div
  class="cut"
  class:follow
  {style}
  data-looks={looks}
  data-widths={follow ? entry.widths.join(' ') : undefined}
>
  <picture>
    {#if entry.lightPath}
      <source data-light media="(prefers-color-scheme: light)" srcset={set(entry.lightPath, 'avif')} {sizes} type="image/avif" />
      <source data-light media="(prefers-color-scheme: light)" srcset={set(entry.lightPath, 'webp')} {sizes} type="image/webp" />
    {/if}
    <source data-dark srcset={set(entry.path, 'avif')} {sizes} type="image/avif" />
    <source data-dark srcset={set(entry.path, 'webp')} {sizes} type="image/webp" />
    <img
      src="{base}{entry.path}-{entry.widths[1] ?? entry.widths[0]}.webp"
      {sizes}
      alt={altText}
      width={entry.width}
      height={entry.height}
      loading="lazy"
      decoding="async"
    />
  </picture>
</div>

<style>
  .cut {
    position: relative;
    overflow: hidden;
    border: var(--hairline) solid var(--border);
    border-radius: var(--radius);
    background: var(--bg-panel);
  }

  .cut img {
    position: absolute;
    left: calc(-100% * var(--x) / var(--w));
    top: calc(-100% * var(--y) / var(--h));
    width: calc(100% / var(--w));
    max-width: none;
    height: auto;
  }

  /* A following slice moves to where the picked workspace keeps its panels.
     Every other workspace keeps the top left corner. */
  :global([data-look='metro']) .follow {
    --x: 0.4 !important;
  }

  :global([data-look='critters']) .follow {
    --x: 0.2 !important;
  }

  :global([data-look='diffuse']) .follow {
    --x: 0.02 !important;
    --y: 0.15 !important;
  }
</style>
