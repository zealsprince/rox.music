<script lang="ts">
  import type { PageData } from './$types'
  import Callout from '$components/Callout.svelte'
  import DownloadButton from '$components/DownloadButton.svelte'
  import Meta from '$components/Meta.svelte'
  import Rich from '$components/Rich.svelte'
  import Screenshot from '$components/Screenshot.svelte'
  import StructuredData from '$components/StructuredData.svelte'
  import { i18n } from '$lib/i18n/context'

  const { data }: { data: PageData } = $props()

  const { t } = i18n()

  const TITLE = t('plg-title')
  const DESCRIPTION = t('plg-title.description')
</script>

<Meta title={t('plg-breadcrumb')} fullTitle={TITLE} description={DESCRIPTION} />
<StructuredData
  release={data.release}
  name={TITLE}
  description={DESCRIPTION}
  breadcrumb={t('plg-breadcrumb')}
/>

<section class="shell narrow intro">
  <h1>{t('plg-h1')}</h1>
  <p class="prose lede">{t('plg-h1.lede')}</p>
</section>

<section class="shell narrow block">
  <h2>{t('plg-what')}</h2>
  <div class="prose">
    <p><Rich key="plg-what.p1" /></p>
    <p>{t('plg-what.p2')}</p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('plg-install')}</h2>
    <div class="prose">
      <p><Rich key="plg-install.p1" /></p>
      <p><Rich key="plg-install.p2" /></p>
      <p>{t('plg-install.p3')}</p>
    </div>
  </div>
</section>

<section class="block">
  <div class="shell narrow">
    <h2>{t('plg-browse')}</h2>
    <div class="prose">
      <p>{t('plg-browse.p1')}</p>
      <p>{t('plg-browse.p2')}</p>
    </div>
    <figure class="capture">
      <Screenshot
        id="plugins-shelf"
        alt={t('plg-browse.shot')}
        sizes="(min-width: 951px) min(54vw, 1000px), 88vw"
      />
      <figcaption><Rich key="plg-browse.caption" /></figcaption>
    </figure>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('plg-play')}</h2>
    <div class="prose">
      <p>{t('plg-play.p1')}</p>
      <p>{t('plg-play.p2')}</p>
      <p>{t('plg-play.p3')}</p>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('plg-radio')}</h2>
  <div class="prose">
    <p>{t('plg-radio.p1')}</p>
    <p>{t('plg-radio.p2')}</p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('plg-trust')}</h2>
    <div class="prose">
      <p>{t('plg-trust.p1')}</p>
      <p>{t('plg-trust.p2')}</p>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('plg-sandbox')}</h2>
  <div class="prose">
    <p>{t('plg-sandbox.p1')}</p>
    <p>{t('plg-sandbox.p2')}</p>
    <p>{t('plg-sandbox.p3')}</p>
    <p>{t('plg-sandbox.p4')}</p>
    <p>{t('plg-sandbox.p5')}</p>
  </div>

  <div class="callout-wrap">
    <Callout label={t('plg-elsewhere')}>
      <p>{t('plg-elsewhere.body')}</p>
    </Callout>
  </div>
</section>

<!-- The visualizer page links to this id. -->
<section class="block band" id="renderers">
  <div class="shell narrow">
    <h2>{t('plg-renderers')}</h2>
    <div class="prose">
      <p><Rich key="plg-renderers.p1" /></p>
      <p><Rich key="plg-renderers.p2" /></p>
      <p>{t('plg-renderers.p3')}</p>
      <p><Rich key="plg-renderers.p4" /></p>
    </div>
  </div>
</section>

<section class="shell narrow block" id="add-ons">
  <h2>{t('plg-addons')}</h2>
  <div class="prose">
    <p>{t('plg-addons.p1')}</p>
    <p>{t('plg-addons.p2')}</p>
    <p><Rich key="plg-addons.p3" /></p>
  </div>
</section>

<section class="block band">
  <div class="shell narrow">
    <h2>{t('plg-write')}</h2>
    <div class="prose">
      <p><Rich key="plg-write.p1" /></p>
      <p><Rich key="plg-write.p2" /></p>
      <p><Rich key="plg-write.p3" /></p>
      <p><Rich key="plg-write.p4" /></p>
    </div>
  </div>
</section>

<section class="shell narrow block">
  <h2>{t('plg-limits')}</h2>
  <ul class="limits">
    <li>{t('plg-limit-scope')}</li>
    <li>{t('plg-limit-signin')}</li>
    <li>{t('plg-limit-python')}</li>
    <li><Rich key="plg-limit-flatpak" /></li>
    <li>{t('plg-limit-macos')}</li>
    <li>{t('plg-limit-windows')}</li>
  </ul>
</section>

<section class="block band closer">
  <div class="shell narrow">
    <h2>{t('plg-closer')}</h2>
    <p class="prose"><Rich key="plg-closer.body" /></p>
    <DownloadButton release={data.release} />
  </div>
</section>
