<script lang="ts">
  import type { System } from '$data/benchmarks'
  import SiLinux from '$components/icons/SiLinux.svelte'
  import SiWindows from '$components/icons/SiWindows.svelte'
  import { bothDrives, count, DEFAULT_SIZE, DEFAULT_STORAGE, DEFAULT_SYSTEM, DRIVES, short, SIZES, STORAGES, SYSTEM_NAMES, SYSTEMS } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  // A page about a player that runs on one system gives no choice of system.
  const { only }: { only?: System } = $props()

  const { t, info } = i18n()

  const ICONS = { linux: SiLinux, windows: SiWindows }

  const systems = $derived(only ? [only] : SYSTEMS)

  // Systems with one drive per library size. The drive switch has nothing to pick there.
  const oneDrive = $derived(systems.filter(system => !bothDrives(system)).join(' '))
  const drives = $derived(systems.some(bothDrives))
</script>

{#if only}
  <!-- The panes are shown by the checked system, so the one system stays a radio. -->
  <input type="radio" name="bench-system" value={only} checked hidden />
{:else}
  <fieldset>
    <legend class="visually-hidden">{t('benchmark-system')}</legend>
    {#each SYSTEMS as system (system)}
      {@const Icon = ICONS[system]}
      <input type="radio" name="bench-system" id="bench-system-{system}" value={system} checked={system === DEFAULT_SYSTEM} />
      <label for="bench-system-{system}" title={SYSTEM_NAMES[system]}>
        <span class="long">{SYSTEM_NAMES[system]}</span>
        <span class="short" aria-hidden="true"><Icon size={15} title="" /></span>
      </label>
    {/each}
  </fieldset>
{/if}

<fieldset>
  <legend class="visually-hidden">{t('benchmark-size')}</legend>
  {#each SIZES as size (size)}
    <input type="radio" name="bench-size" id="bench-size-{size}" value={size} checked={size === DEFAULT_SIZE} />
    <label for="bench-size-{size}">
      <span class="long">{t('benchmark-size-tracks', { tracks: count(info.htmlLang, size) })}</span>
      <span class="short" aria-hidden="true">{short(info.htmlLang, size)}</span>
    </label>
  {/each}
</fieldset>

{#if drives}
  <fieldset data-without={oneDrive || undefined}>
    <legend class="visually-hidden">{t('benchmark-drive')}</legend>
    {#each STORAGES as storage (storage)}
      <input type="radio" name="bench-storage" id="bench-storage-{storage}" value={storage} checked={storage === DEFAULT_STORAGE} />
      <label for="bench-storage-{storage}">{t(DRIVES[storage].short)}</label>
    {/each}
  </fieldset>
{/if}

<style>
  fieldset {
    display: inline-flex;
    min-width: 0;
    margin: 0;
    padding: 3px;
    border: 1px solid var(--border);
    border-radius: 8px;
    background: var(--bg-panel);
  }

  /* Not display: none, so the radios stay focusable by keyboard. */
  input {
    position: absolute;
    width: 1px;
    height: 1px;
    opacity: 0;
    pointer-events: none;
  }

  label {
    padding: 0.42em 0.8em;
    border-radius: 5px;
    color: var(--text-muted);
    font-size: clamp(13px, 0.94vw, 16px);
    font-weight: 500;
    line-height: 1.4;
    white-space: nowrap;
    cursor: pointer;
  }

  label:hover {
    color: var(--text-bright);
  }

  input:checked + label {
    background: var(--accent);
    color: var(--text-on-accent);
  }

  /* Focus has to show on the label, since the input it belongs to is invisible. */
  input:focus-visible + label {
    outline: 2px solid var(--accent);
    outline-offset: 3px;
  }

  .short {
    display: none;
  }

  /* Where the row is too narrow for the words, the systems become their icons
     and the sizes their short form. The words stay for a screen reader. The row
     that holds the switches names itself `bench-pick`. */
  @container bench-pick (max-width: 560px) {
    .long {
      position: absolute;
      width: 1px;
      height: 1px;
      overflow: hidden;
      clip-path: inset(50%);
    }

    .short {
      display: inline-flex;
      vertical-align: -0.12em;
    }

    label {
      padding-inline: 0.7em;
    }
  }

  @media (max-width: 420px) {
    label {
      padding-inline: 0.55em;
    }
  }
</style>
