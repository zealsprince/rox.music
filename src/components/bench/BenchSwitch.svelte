<script lang="ts">
  import { count, DEFAULT_SIZE, DEFAULT_SYSTEM, LIBRARIES, SIZES, SYSTEM_NAMES, SYSTEMS } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  const { t, info } = i18n()
</script>

<fieldset>
  <legend class="visually-hidden">{t('benchmark-system')}</legend>
  {#each SYSTEMS as system (system)}
    <input type="radio" name="bench-system" id="bench-system-{system}" value={system} checked={system === DEFAULT_SYSTEM} />
    <label for="bench-system-{system}">{SYSTEM_NAMES[system]}</label>
  {/each}
</fieldset>

<fieldset>
  <legend class="visually-hidden">{t('benchmark-size')}</legend>
  {#each SIZES as size (size)}
    <input type="radio" name="bench-size" id="bench-size-{size}" value={size} checked={size === DEFAULT_SIZE} />
    <label for="bench-size-{size}">{t(LIBRARIES[size].short, { tracks: count(info.htmlLang, size) })}</label>
  {/each}
</fieldset>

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
    padding: 0.42em 1em;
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

  @media (max-width: 420px) {
    label {
      padding-inline: 0.7em;
    }
  }
</style>
