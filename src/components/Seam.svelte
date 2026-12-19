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

<div class="seam" aria-hidden="true" class:scale class:first={n === 1} style:--at={at}>
  <span style:--above={ink[above]} style:--below={ink[below]}>{String(n).padStart(2, '0')}</span>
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

  span {
    position: absolute;
    left: calc(var(--at) * 100%);
    translate: calc(var(--at) * -100%) -50%;
    padding-inline: 0.09em 0.14em;
    background: linear-gradient(var(--above) 50%, var(--below) 50%);
    background-clip: text;
    color: transparent;
    font: 910 clamp(40px, 5.7vw, 116px) / 1 var(--font-display);
    font-variation-settings: 'wdth' 75;
    letter-spacing: -0.08em;
    transform: skewX(-10deg);
  }

  .first span {
    translate: 0 4px;
    background: none;
    color: var(--below);
  }

  :global(html[data-look='diffuse']) .seam span {
    background: none;
    color: var(--accent-text);
  }

  /* A short fader scale flanks the number at the entrance to Audio. */
  .scale::before,
  .scale::after {
    content: '';
    position: absolute;
    top: -7px;
    width: min(28vw, 480px);
    height: 14px;
    background:
      repeating-linear-gradient(to right, currentcolor 0 1px, transparent 1px 8px) center / 100% 6px no-repeat,
      repeating-linear-gradient(to right, currentcolor 0 1px, transparent 1px 40px);
    mask-image: linear-gradient(to right, transparent, black);
    opacity: 0.48;
  }

  .scale::before {
    right: calc(50% + clamp(44px, 5.5vw, 104px));
  }

  .scale::after {
    left: calc(50% + clamp(44px, 5.5vw, 104px));
    scale: -1 1;
  }

  @media (forced-colors: active) {
    span {
      color: CanvasText;
    }
  }
</style>
