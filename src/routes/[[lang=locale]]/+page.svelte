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

  // The plates below, in page order, with what each is filled with. A seam
  // takes its numbers and inks from here, so a section added, moved or
  // refilled gets its line here too. `marks` are real units or extensions
  // shown in that section. The hero has no number: the count starts after it.
  const PLATES: { id: string, plate: Plate, marks?: string }[] = [
    { id: 'top', plate: 'plain' },
    { id: 'library', plate: 'plain', marks: 's  MB' },
    { id: 'sources', plate: 'flood' },
    { id: 'integrations', plate: 'plain', marks: '.roxp' },
    { id: 'sound', plate: 'plain', marks: 'Hz  dB' },
    { id: 'visuals', plate: 'dark' },
    { id: 'exchange', plate: 'flood', marks: '.roxw  .roxo  .roxp  .roxr' },
    { id: 'guides', plate: 'plain' },
  ]

  // The seam above plate `id`. Its mark steps from the left edge of the
  // content to the right, one step per seam, so the bars make a staircase.
  function seam(id: string) {
    const index = PLATES.findIndex(plate => plate.id === id)
    return {
      n: index,
      of: PLATES.length - 1,
      id,
      above: PLATES[index - 1].plate,
      below: PLATES[index].plate,
      at: (index - 1) / (PLATES.length - 2),
      marks: PLATES[index].marks,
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
<Seam {...seam('integrations')} />
<Integrations />
<Seam {...seam('sound')} />
<Sound />
<Seam {...seam('visuals')} />
<Visuals />
<Seam {...seam('exchange')} />
<Exchange />
<Seam {...seam('guides')} />
<Guides />
