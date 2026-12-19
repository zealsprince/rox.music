<script lang="ts" module>
  /** What a home plate is filled with, which decides the ink drawn on it. */
  export type Plate = 'plain' | 'flood' | 'dark'
</script>

<script lang="ts">
  interface Props {
    /** The incoming plate's number, counting from 1. */
    n: number
    /** How many plates the page has. */
    of: number
    /** The incoming plate's anchor. */
    id: string
    above: Plate
    below: Plate
    /** Where the mark sits across the content, 0 at the left edge, 1 at the right. */
    at: number
    /** Real file extensions or units from the incoming section. */
    marks?: string
  }

  const { n, of, id, above, below, at, marks }: Props = $props()

  // Text ink and bar colour per plate. The dark plate is the footage section,
  // dark in both themes, so it can't follow --text-bright. On a flood the
  // accent is the flood itself.
  const INK: Record<Plate, string> = {
    plain: 'var(--text-bright)',
    flood: 'var(--on-flood)',
    dark: '#f4f3ef',
  }

  const BAR: Record<Plate, string> = {
    plain: 'var(--accent)',
    flood: 'var(--on-flood)',
    dark: 'var(--look)',
  }

  const pad = (value: number): string => String(value).padStart(2, '0')

  // Past the middle the mark hangs from its right end, so its label can't run
  // off the content.
  const flip = $derived(at > 0.5)
</script>

<!--
  A home seam: a comb along the boundary, a heavy bar whose position steps
  across the page from seam to seam, and the incoming plate's number hanging
  under it, inside the plate it counts. The whole thing is drawn twice, once
  clipped to each plate and inked for it, so the comb and bar change colour
  where the plates meet.
-->
<div
  class="seam"
  aria-hidden="true"
  style:--at={at}
  style:--ink-up={INK[above]}
  style:--ink-down={INK[below]}
  style:--bar-up={BAR[above]}
  style:--bar-down={BAR[below]}
>
  {#each ['up', 'down'] as side (side)}
    <div class="half {side}">
      <div class="stage">
        <span class="comb"></span>
        <span class="stair"></span>
        <span class="mark" class:flip>
          <span class="numeral">{pad(n)}</span>
          <span class="tag">
            <span>{pad(n)} / {pad(of)}</span>
            <span>#{id}</span>
            {#if marks}
              <span>{marks}</span>
            {/if}
          </span>
        </span>
      </div>
    </div>
  {/each}
</div>

<style>
  .seam {
    --reach: 320px;
    /* The bar's share of the content width. */
    --bar-f: 0.125;

    position: relative;
    z-index: 4;
    height: 0;
    pointer-events: none;
    user-select: none;
  }

  .half {
    position: absolute;
    left: 0;
    right: 0;
    overflow: hidden;
  }

  .up {
    bottom: 0;
    height: var(--reach);
    color: var(--ink-up);
    --bar: var(--bar-up);
  }

  .down {
    top: 0;
    height: var(--reach);
    color: var(--ink-down);
    --bar: var(--bar-down);
  }

  /* The seam line is the stage's top edge in both halves. */
  .stage {
    position: absolute;
    left: var(--edge);
    right: var(--edge);
    height: 0;
  }

  .up .stage {
    top: 100%;
  }

  .down .stage {
    top: 0;
  }

  /* A tick every 8px across the content, a long one every 64px. */
  .comb {
    position: absolute;
    left: 0;
    right: 0;
    top: -10px;
    height: 20px;
    background:
      repeating-linear-gradient(to right, currentcolor 0 1px, transparent 1px 8px) 0 6px / 100% 8px no-repeat,
      repeating-linear-gradient(to right, currentcolor 0 1px, transparent 1px 64px) 0 0 / 100% 20px no-repeat,
      linear-gradient(currentcolor 0 0) 0 50% / 100% 1px no-repeat;
    opacity: 0.5;
  }

  .stair,
  .mark {
    position: absolute;
    left: calc(var(--at) * (1 - var(--bar-f)) * 100%);
  }

  .mark {
    top: 0;
    display: flex;
    align-items: flex-start;
    gap: clamp(12px, 1.2vw, 24px);
  }

  .mark.flip {
    left: auto;
    right: calc((1 - var(--at)) * (1 - var(--bar-f)) * 100%);
    flex-direction: row-reverse;
  }

  .stair {
    top: -5px;
    width: calc(var(--bar-f) * 100%);
    height: 10px;
    background: var(--bar);
  }

  /* Outlined, so it never fills over what's behind it. It hangs from the
     seam into the section it numbers, sized to that section's top padding.
     Standing above the seam it read as a number on the section before. */
  .numeral {
    margin-top: 12px;
    font: 800 clamp(56px, 5.4vw, 116px) / 0.74 var(--font-display);
    font-variation-settings: 'wdth' 72;
    letter-spacing: -0.06em;
    -webkit-text-fill-color: transparent;
    -webkit-text-stroke: 1.5px currentcolor;
  }

  .tag {
    display: flex;
    gap: 1.6em;
    margin-top: 14px;
    font: 500 clamp(10px, 0.66vw, 13px) / 1 var(--font-mono);
    letter-spacing: 0.12em;
    white-space: nowrap;
  }

  /* On a phone the numeral would crowd the plates. The bar, comb and label
     carry the seam on their own. */
  @media (max-width: 700px) {
    .numeral {
      display: none;
    }

    .mark,
    .mark.flip {
      left: 0;
      right: auto;
      flex-direction: row;
    }

    .tag {
      gap: 1.2em;
    }
  }

  @media (max-width: 950px) {
    .seam {
      --bar-f: 0.2;
    }
  }
</style>
