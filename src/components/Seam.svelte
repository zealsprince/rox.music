<script lang="ts" module>
  export type Plate = 'plain' | 'flood'
</script>

<script lang="ts">
  interface Props {
    n: number
    above: Plate
    below: Plate
    at: number
    scale: boolean
  }

  const { n, above, below, at, scale }: Props = $props()

  const ink: Record<Plate, string> = {
    plain: 'var(--accent)',
    flood: 'var(--on-flood)',
  }
</script>

<div class="seam" aria-hidden="true" class:scale class:first={n === 1} style:--at={at} data-above={above}>
  <div class="track">
    <div class="mark">
      <span style:--above={ink[above]} style:--below={ink[below]}>{String(n).padStart(2, '0')}</span>
    </div>
  </div>
</div>

<style>
  .seam {
    position: relative;
    z-index: 4;
    margin-inline: var(--edge);
    height: 0;
    pointer-events: none;
    user-select: none;
  }

  /* Room for the number either side of the cut, which is its middle. */
  .track {
    position: absolute;
    inset: -80px 0;
  }

  /* The number slides across the page from seam to seam. */
  .mark {
    position: absolute;
    top: 50%;
    left: calc(var(--at) * 100%);
    translate: calc(var(--at) * -100%) -50%;
  }

  span {
    display: block;
    padding-inline: 0.09em 0.14em;
    background: linear-gradient(var(--above) 50%, var(--below) 50%);
    background-clip: text;
    color: transparent;
    font: 910 clamp(40px, 5.7vw, 116px) / 1 var(--font-display);
    font-variation-settings: 'wdth' 75;
    letter-spacing: -0.08em;
    transform: skewX(-10deg);
  }

  .first .mark {
    translate: 0 4px;
  }

  .first span {
    background: none;
    color: var(--below);
  }

  :global(html[data-look='diffuse']) .seam span {
    background: none;
    color: var(--accent-text);
  }

  /* A ruler runs edge to edge through the number on either side of
     Composition. The seam gives up its margins so each half can run to the
     page edge, where it's clipped. The clip sits on the track because WebKit
     cuts off everything outside a box that clips one axis once it draws the box
     on its own layer, and the seam has no height. */
  .scale {
    margin-inline: 0;
  }

  .scale .track {
    overflow: clip;
  }

  .scale .mark {
    left: calc(var(--edge) + var(--at) * (100% - 2 * var(--edge)));
  }

  .scale .mark::before,
  .scale .mark::after {
    --gap: clamp(14px, 1.8vw, 40px);

    content: '';
    position: absolute;
    top: calc(50% - 7px);
    width: 100vw;
    height: 14px;
    background:
      repeating-linear-gradient(to right, currentcolor 0 1px, transparent 1px 8px) center / 100% 6px no-repeat,
      repeating-linear-gradient(to right, currentcolor 0 1px, transparent 1px 40px);
    opacity: 0.48;
  }

  .scale .mark::before {
    right: calc(100% + var(--gap));
  }

  .scale .mark::after {
    left: calc(100% + var(--gap));
    scale: -1 1;
  }

  @media (forced-colors: active) {
    span {
      color: CanvasText;
    }
  }
</style>
