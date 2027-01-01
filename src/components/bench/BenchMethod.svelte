<script lang="ts">
  import type { View } from '$data/benchmarks'
  import { count, DRIVES, field, SYSTEM_NAMES } from '$data/benchmarks'
  import { i18n } from '$lib/i18n/context'

  const { view }: { view: View } = $props()

  const { t, info } = i18n()

  const library = $derived(t(DRIVES[view.storage].long, { tracks: count(info.htmlLang, view.size) }))
  const starred = $derived(field(view).some(row => row.leftOut))
</script>

<p>
  {t('benchmark-method', { system: SYSTEM_NAMES[view.system], library })}
  {t(view.system === 'linux' ? 'benchmark-method.linux' : 'benchmark-method.windows')}
  {t('benchmark-method.import')}
</p>
{#if starred}
  <p><sup>*</sup> {t('benchmark-method.left-out')}</p>
{/if}
