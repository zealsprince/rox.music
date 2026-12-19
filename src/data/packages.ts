export interface PackageSource {
  id: string
  name: string
  /**
   * Message key. Value is the scope line beside the name, `.body` the prose
   * under the commands, `.caveat` the fine print where there is any, and
   * `.link` the label on the outbound link.
   */
  key: string
  commands: string[]
  /** Whether this entry carries a `.caveat` attribute. */
  caveat: boolean
  href: string
}

// rox-player-bin on the AUR repackages the linux-x86_64 release tarball, so its
// installs land in the download counts.
export const PACKAGES: PackageSource[] = [
  {
    id: 'aur',
    name: 'Arch Linux',
    key: 'package-aur',
    commands: ['yay -S rox-player[-bin|-git]'],
    caveat: false,
    href: 'https://aur.archlinux.org/packages/rox-player',
  },
  {
    id: 'nix',
    name: 'Nix and NixOS',
    key: 'package-nix',
    commands: [
      'nix run github:zealsprince/rox',
      'nix profile install github:zealsprince/rox',
    ],
    caveat: false,
    href: 'https://github.com/zealsprince/rox/blob/main/flake.nix',
  },
]
