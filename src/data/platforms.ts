// Relative, not `$types/release`: channels.ts imports this under tsx too, where
// the alias doesn't exist.
import type { Arch, Platform, Release, ReleaseAsset } from '../types/release'

// The artifact slugs have to match the `artifact` values in rox's
// .github/workflows/release.yml matrix.

/** The Linux artifact slug, shared by the tarball and the AppImage. */
const LINUX = 'linux-x86_64'
const LINUX_ARM = 'linux-aarch64'
const WINDOWS = 'windows-x86_64'
const WINDOWS_ARM = 'windows-aarch64'

export const PLATFORMS: Platform[] = [
  {
    id: 'linux',
    label: 'Linux',
    artifact: LINUX,
    arch: 'x86_64',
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
      // rox's ARM job may fail without holding the release, so any of these can be missing.
      {
        id: 'arm-archive',
        suffix: `${LINUX_ARM}.tar.gz`,
        key: 'download-btn-tarball',
        steps: ['install-linux-tarball'],
        arch: 'aarch64',
      },
      {
        id: 'arm-alt',
        suffix: '_arm64.deb',
        key: 'download-btn-deb',
        steps: ['install-linux-deb'],
        arch: 'aarch64',
      },
      {
        id: 'arm-appimage',
        suffix: `${LINUX_ARM}.AppImage`,
        key: 'download-btn-appimage',
        steps: ['install-linux-appimage'],
        arch: 'aarch64',
      },
      {
        id: 'arm-flatpak',
        suffix: 'flatpak-aarch64.flatpak',
        key: 'download-btn-flatpak',
        steps: ['install-linux-flatpak'],
        arch: 'aarch64',
      },
    ],
    arm: 'install-linux-arm',
  },
  {
    id: 'macos',
    label: 'macOS',
    artifact: 'macos-aarch64',
    arch: 'aarch64',
    archive: 'dmg',
    steps: ['install-macos-1', 'install-macos-2'],
    footnote: null,
    cta: 'download-btn-dmg',
    alts: [],
  },
  {
    id: 'windows',
    label: 'Windows',
    artifact: WINDOWS,
    arch: 'x86_64',
    archive: 'zip',
    steps: ['install-windows-portable'],
    footnote: null,
    cta: 'download-btn-portable',
    alts: [
      {
        id: 'alt',
        suffix: `${WINDOWS}-setup.exe`,
        key: 'download-btn-installer',
        steps: ['install-windows-installer'],
        lead: true,
      },
      {
        id: 'arm-alt',
        suffix: `${WINDOWS_ARM}-setup.exe`,
        key: 'download-btn-installer',
        steps: ['install-windows-installer'],
        arch: 'aarch64',
      },
      {
        id: 'arm-archive',
        suffix: `${WINDOWS_ARM}.zip`,
        key: 'download-btn-portable',
        steps: ['install-windows-portable'],
        arch: 'aarch64',
      },
    ],
    arm: 'install-windows-arm',
  },
]

export const PLATFORM_BY_ID = Object.fromEntries(
  PLATFORMS.map(p => [p.id, p]),
) as Record<Platform['id'], Platform>

/** The ARM builds a release carries beside the x86_64 ones, in the order their platform lists them. */
export function armAssets(release: Release, platform: Platform): (ReleaseAsset & { key: string })[] {
  return platform.alts.flatMap((alt) => {
    const asset = alt.arch === 'aarch64'
      && release.alts.find(a => a.platform === platform.id && a.name.endsWith(alt.suffix))

    return asset ? [{ ...asset, key: alt.key }] : []
  })
}

export interface OneClickAsset extends ReleaseAsset {
  arch: Arch
}

/**
 * What a one-click download hands each platform: the alt the download page
 * leads with where the release carries it, which is the Windows installer,
 * and the archive everywhere else. The platform's own architecture comes
 * before its ARM build, since enhance.js takes the first where the browser
 * doesn't say which one it's on.
 */
export function oneClickAssets(release: Release): OneClickAsset[] {
  return release.assets.flatMap((archive) => {
    const platform = PLATFORM_BY_ID[archive.platform]
    const lead = platform.alts.find(alt => alt.lead && !alt.arch)
    const own = lead && release.alts.find(asset =>
      asset.platform === platform.id && asset.name.endsWith(lead.suffix))

    return [
      { ...(own ?? archive), arch: platform.arch },
      ...armAssets(release, platform).slice(0, 1).map(asset => ({ ...asset, arch: 'aarch64' as const })),
    ]
  })
}
