/** Keys are written out, never derived from the path, so check-locales.ts can grep them. */
export interface SidePage {
  path: string
  /** Message key. Value is the link text, `.blurb` the line under it. */
  key: string
  /** Screenshot id this page shows, for the sitemap's image entries. */
  image?: string
}

export const SIDE_PAGES: SidePage[] = [
  { path: '/stream', key: 'page-stream' },
  { path: '/setups', key: 'page-setups', image: 'setup-health-tiles' },
  { path: '/foobar2000-alternative', key: 'page-foobar2000-alternative', image: 'catrox' },
  { path: '/catrox', key: 'page-catrox', image: 'catrox' },
  { path: '/nekorox', key: 'page-nekorox', image: 'nekorox' },
  { path: '/music-visualizer', key: 'page-music-visualizer', image: 'critters' },
  { path: '/cue-sheets', key: 'page-cue-sheets' },
  { path: '/mp3tag-alternative', key: 'page-mp3tag-alternative' },
  { path: '/musicbee-alternative', key: 'page-musicbee-alternative' },
  { path: '/replaygain', key: 'page-replaygain' },
  { path: '/control', key: 'page-control' },
  { path: '/plugins', key: 'page-plugins', image: 'plugins-shelf' },
  { path: '/best-music-player', key: 'page-best-music-player' },
  { path: '/benchmarks', key: 'page-benchmarks' },
  { path: '/linux', key: 'page-linux' },
  { path: '/windows', key: 'page-windows' },
  { path: '/macos', key: 'page-macos' },
  { path: '/how-rox-is-made', key: 'page-made' },
]

export const HUB = {
  path: '/more',
  key: 'nav-more',
} as const
