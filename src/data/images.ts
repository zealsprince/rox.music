// Widths the screenshot encoder tries. optimize-images.ts always adds the source's
// own width on top, and screenshots.generated.json records what got written.
export const SCREENSHOT_WIDTHS = [640, 1024, 1440, 1920] as const

export interface ScreenshotEntry {
  /** Intrinsic size of the source, for reserving the box before load. */
  width: number
  height: number
  /** Widths that exist on disk for this image. */
  widths: number[]
  /** Absolute site path of the served files, minus the `-<width>.<ext>` tail. */
  path: string
  /** Same, for the light-theme counterpart, when one was encoded. */
  lightPath?: string
}

export type ScreenshotManifest = Record<string, ScreenshotEntry>
