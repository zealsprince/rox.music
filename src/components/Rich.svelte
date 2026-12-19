<script lang="ts">
  import type { MessageArgs } from '$lib/i18n'
  import { i18n } from '$lib/i18n/context'

  interface Props {
    /** Catalog key. The message may carry links, `code`, **bold** and _italic_. */
    key: string
    args?: MessageArgs
  }

  const { key, args }: Props = $props()

  const { rich } = i18n()
</script>

<!--
  What reaches {@html}: a message from src/locales, HTML-escaped, with the
  inline forms in $lib/i18n turned back into tags. The catalogs are files in
  this repo and no visitor input gets near it.
-->
<!-- eslint-disable-next-line svelte/no-at-html-tags -->
{@html rich(key, args)}
