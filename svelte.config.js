import adapter from '@sveltejs/adapter-static'
import { vitePreprocess } from '@sveltejs/vite-plugin-svelte'

export default {
  preprocess: vitePreprocess(),
  kit: {
    adapter: adapter({
      pages: 'build',
      assets: 'build',
      // GitHub Pages serves build/404.html for unmatched paths, and
      // src/routes/404 prerenders to it. A `fallback: '404.html'` would overwrite
      // it with an app shell that stays blank while csr is off.
      strict: true,
    }),
    paths: {
      // Pages serves /download with or without a trailing slash, and relative
      // asset paths break on one of the two.
      relative: false,
    },
    alias: {
      $components: 'src/components',
      $data: 'src/data',
      $types: 'src/types',
    },
  },
}
