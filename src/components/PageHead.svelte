<!--
  The head of a page whose title is a message and whose description is that
  message's `.description`.
-->
<script lang="ts">
  import type { MessageArgs } from '$lib/i18n'
  import type { Release } from '$types/release'
  import Meta from '$components/Meta.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    /** The title's message key. */
    key: string
    /** Passed to the title and the description alike. */
    args?: MessageArgs
    breadcrumb: string
    release: Release
    image?: string
    imageAlt?: string
  }

  const { key, args, breadcrumb, release, image, imageAlt }: Props = $props()

  const { t } = i18n()

  const title = $derived(t(key, args))
  const description = $derived(t(`${key}.description`, args))
</script>

<Meta {title} {description} {image} {imageAlt} />
<StructuredData {release} name={title} {description} {image} {breadcrumb} />
