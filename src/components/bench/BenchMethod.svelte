<script lang="ts">
  import type { Size, System } from '$data/benchmarks'
  import { count, field, LIBRARIES, SYSTEM_NAMES } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  const { system, size }: { system: System, size: Size } = $props()

  const { t, info } = i18n()

  const library = $derived(t(LIBRARIES[size].long, { tracks: count(info.htmlLang, size) }))
  const starred = $derived(field(system, size).some(row => row.leftOut))
</script>

<p>
  {t('benchmark-method', { system: SYSTEM_NAMES[system], library })}
  {t(system === 'linux' ? 'benchmark-method.linux' : 'benchmark-method.windows')}
  {t('benchmark-method.import')}
</p>
{#if starred}
  <p><sup>*</sup> {t('benchmark-method.left-out')}</p>
{/if}
