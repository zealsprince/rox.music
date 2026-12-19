import { SITE } from './site'

/**
 * The one v1 release whose data folder v2 converts. Mirrors `LAST_V1` in rox's
 * crates/rox-core/src/release.rs: change both together.
 */
export const BRIDGE_VERSION = '1.36.5'

export const BRIDGE_NOTES = `${SITE.releases}/tag/v${BRIDGE_VERSION}`
