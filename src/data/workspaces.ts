export interface Workspace {
  id: string
  /** The name rox gives the workspace, untranslated to match the app's own UI. */
  name: string
  /** Message key. Value is the one-line blurb, `.alt` is the alt text. */
  key: string
}

// Ids match the screenshot ids in scripts/optimize-images.ts.
export const WORKSPACES: Workspace[] = [
  { id: 'default', name: 'Default', key: 'workspace-default' },
  { id: 'evergreen', name: 'Evergreen', key: 'workspace-evergreen' },
  { id: 'critters', name: 'Critters', key: 'workspace-critters' },
  { id: 'metro', name: 'Metro', key: 'workspace-metro' },
  { id: 'phosphor', name: 'Phosphor', key: 'workspace-phosphor' },
  { id: 'catrox', name: 'CaTRoX', key: 'workspace-catrox' },
  { id: 'diffuse', name: 'Diffuse', key: 'workspace-diffuse' },
  { id: 'llama', name: 'Llama', key: 'workspace-llama' },
  { id: 'foobar', name: 'Foobar', key: 'workspace-foobar' },
]

/** Passed to messages as `$count`. The catalogs spell it out in `workspace-count`. */
export const WORKSPACE_COUNT: number = WORKSPACES.length
