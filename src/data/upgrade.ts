import { SITE } from './site'

/**
 * The one v1 release whose data folder v2 converts. Anyone on an older version
 * updates to this one first, and the download page's upgrade notice names it.
 *
 * Mirrors `LAST_V1` in rox (crates/rox-core/src/release.rs on v2). Change both
 * together.
 */
export const BRIDGE_VERSION = '1.36.5'

/** Its release page, whose notes carry the full story, going back included. */
export const BRIDGE_NOTES = `${SITE.releases}/tag/v${BRIDGE_VERSION}`
