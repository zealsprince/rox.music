import type { Platform } from '$types/release'

export interface Section {
  heading: string
  /** Message keys, one paragraph each. */
  body: string[]
  commands?: string[]
}

export interface PlatformPage {
  id: Platform['id']
  /**
   * Message key. Value is the `<title>`, with `.description`, `.h1`, `.lede` and
   * `.aside` as attributes.
   */
  key: string
  sections: Section[]
  limits: string[]
  /** Replaces the first limit when the release has ARM builds for this platform. */
  armLimit?: string
}

export const PLATFORM_PAGES: Record<Platform['id'], PlatformPage> = {
  linux: {
    id: 'linux',
    key: 'linux',
    sections: [
      {
        heading: 'linux-why',
        body: ['linux-why-1', 'linux-why-2', 'linux-why-3'],
      },
      {
        heading: 'linux-install',
        body: ['linux-install-1', 'linux-install-2', 'linux-install-3'],
        commands: [
          'yay -S rox-player',
          'nix run github:zealsprince/rox',
          'nix profile install github:zealsprince/rox',
        ],
      },
      {
        heading: 'linux-display',
        body: ['linux-display-1'],
      },
      {
        heading: 'linux-alsa',
        body: ['linux-alsa-1', 'linux-alsa-2', 'linux-alsa-3'],
      },
      {
        heading: 'linux-desktop',
        body: ['linux-desktop-1', 'linux-desktop-2'],
      },
      {
        heading: 'linux-benchmarks',
        body: ['linux-benchmarks-1'],
      },
    ],
    limits: ['linux-limit-arch', 'linux-limit-plugins'],
    armLimit: 'linux-limit-arm',
  },

  windows: {
    id: 'windows',
    key: 'windows',
    sections: [
      {
        heading: 'windows-awkward',
        body: ['windows-awkward-1', 'windows-awkward-2'],
      },
      {
        heading: 'windows-install',
        body: ['windows-install-1', 'windows-install-2', 'windows-install-3'],
        commands: ['rox.exe --portable'],
      },
      {
        heading: 'windows-wasapi',
        body: ['windows-wasapi-1', 'windows-wasapi-2'],
      },
      {
        heading: 'windows-integration',
        body: ['windows-integration-1', 'windows-integration-2'],
      },
      {
        heading: 'windows-renderers',
        body: ['windows-renderers-1'],
      },
    ],
    limits: ['windows-limit-arch', 'windows-limit-plugins'],
    armLimit: 'windows-limit-arm',
  },

  macos: {
    id: 'macos',
    key: 'macos',
    sections: [
      {
        heading: 'macos-gap',
        body: ['macos-gap-1', 'macos-gap-2'],
      },
      {
        heading: 'macos-install',
        body: ['macos-install-1'],
      },
      {
        heading: 'macos-native',
        body: ['macos-native-1', 'macos-native-2'],
      },
      {
        heading: 'macos-coreaudio',
        body: ['macos-coreaudio-1'],
      },
      {
        heading: 'macos-renderers',
        body: ['macos-renderers-1'],
      },
    ],
    limits: ['macos-limit-silicon', 'macos-limit-xcode', 'macos-limit-plugins'],
  },
}
