import type { PageServerLoad } from './$types'
import { loadDownloads } from '$lib/server/downloads'
import { loadReleases } from '$lib/server/release'

export const load: PageServerLoad = async () => {
  // The stable build comes from the root layout as `release`.
  const { candidate } = await loadReleases()
  return {
    candidate,
    downloads: await loadDownloads(),
  }
}
