<script lang="ts">
  import type { Plate } from '$components/Seam.svelte'
  import type { PageData } from './$types'
  import { base } from '$app/paths'
  import Exchange from '$components/home/Exchange.svelte'
  import Guides from '$components/home/Guides.svelte'
  import Integrations from '$components/home/Integrations.svelte'
  import Library from '$components/home/Library.svelte'
  import Opening from '$components/home/Opening.svelte'
  import Queue from '$components/home/Queue.svelte'
  import Sound from '$components/home/Sound.svelte'
  import Visuals from '$components/home/Visuals.svelte'
  import Meta from '$components/Meta.svelte'
  import Seam from '$components/Seam.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { SITE } from '$data/site'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t } = i18n()

  // Each track number straddles the two colours at the cut.
  const sections = [
    ['top', 'plain'],
    ['library', 'plain'],
    ['sources', 'flood'],
    ['sound', 'plain'],
    ['visuals', 'plain'],
    ['integrations', 'plain'],
    ['exchange', 'flood'],
    ['guides', 'plain'],
  ] as const satisfies readonly [string, Plate][]

  function seam(id: typeof sections[number][0]) {
    const n = sections.findIndex(([key]) => key === id)
    return {
      n,
      above: sections[n - 1][1],
      below: sections[n][1],
      scale: id === 'visuals' || id === 'integrations',
      at: (n - 1) / (sections.length - 2),
    }
  }
</script>

<svelte:head>
  <script defer src="{base}/js/home.js"></script>
</svelte:head>

<Meta
  title={SITE.name}
  fullTitle={t('site-tagline')}
  description={t('site-description')}
/>
<StructuredData
  release={data.release}
  name={t('site-tagline')}
  description={t('site-description')}
/>

<Opening release={data.release} />
<Seam {...seam('library')} />
<Library />
<Seam {...seam('sources')} />
<Queue />
<Seam {...seam('sound')} />
<Sound />
<Seam {...seam('visuals')} />
<Visuals />
<Seam {...seam('integrations')} />
<Integrations />
<Seam {...seam('exchange')} />
<Exchange />
<Seam {...seam('guides')} />
<Guides />
