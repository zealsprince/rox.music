// Relative, not `$types/release`: channels.ts imports this under tsx too, where
// the alias doesn't exist.
import type { Platform, Release, ReleaseAsset } from '../types/release'

// The artifact slugs have to match the `artifact` values in rox's
// .github/workflows/release.yml matrix.

/** The Linux artifact slug, shared by the tarball and the AppImage. */
const LINUX = 'linux-x86_64'

export const PLATFORMS: Platform[] = [
  {
    id: 'linux',
    label: 'Linux',
    artifact: LINUX,
    archive: 'tar.gz',
    steps: ['install-linux-tarball'],
    footnote: 'install-linux-note',
    cta: 'download-btn-tarball',
    alts: [
      // cargo-deb names it rox_<version>_amd64.deb, so the slug never appears.
      {
        id: 'alt',
        suffix: '_amd64.deb',
        key: 'download-btn-deb',
        steps: ['install-linux-deb'],
      },
      {
        id: 'appimage',
        suffix: `${LINUX}.AppImage`,
        key: 'download-btn-appimage',
        steps: ['install-linux-appimage'],
      },
      // Built by rox's flatpak.yml, which names the bundle with its own slug.
      {
        id: 'flatpak',
        suffix: 'flatpak-x86_64.flatpak',
        key: 'download-btn-flatpak',
        steps: ['install-linux-flatpak'],
      },
    ],
  },
  {
    id: 'macos',
    label: 'macOS',
    artifact: 'macos-aarch64',
    archive: 'dmg',
    steps: ['install-macos-1', 'install-macos-2'],
    footnote: null,
    cta: 'download-btn-dmg',
    alts: [],
  },
  {
    id: 'windows',
    label: 'Windows',
    artifact: 'windows-x86_64',
    archive: 'zip',
    steps: ['install-windows-portable'],
    footnote: null,
    cta: 'download-btn-portable',
    alts: [
      {
        id: 'alt',
        suffix: '-setup.exe',
        key: 'download-btn-installer',
        steps: ['install-windows-installer'],
        lead: true,
      },
    ],
  },
]

export const PLATFORM_BY_ID = Object.fromEntries(
  PLATFORMS.map(p => [p.id, p]),
) as Record<Platform['id'], Platform>

/**
 * What a one-click download hands each platform: the alt the download page
 * leads with where the release carries it, which is the Windows installer,
 * and the archive everywhere else.
 */
export function oneClickAssets(release: Release): ReleaseAsset[] {
  return release.assets.map((archive) => {
    const lead = PLATFORM_BY_ID[archive.platform].alts.find(alt => alt.lead)
    if (!lead)
      return archive

    const asset = release.alts.find(alt =>
      alt.platform === archive.platform && alt.name.endsWith(lead.suffix))

    return asset ?? archive
  })
}
