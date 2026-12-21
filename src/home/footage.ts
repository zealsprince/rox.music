// ── Footage ──

import { still } from './active'

// Plays a muted loop while it's on screen and stops it once it leaves. With
// reduced motion the poster stays up.
export function wireFootage(): void {
  const videos = [...document.querySelectorAll<HTMLVideoElement>('video[data-play-in-view]')]
  if (!videos.length)
    return

  const visible = new Set<HTMLVideoElement>()

  // A hidden tab still intersects, so its loop would download and play unseen.
  const shown = (video: HTMLVideoElement): boolean => !video.closest('.tab-pane:not(.current)')

  const play = (video: HTMLVideoElement): void => {
    if (still.matches || !shown(video))
      return

    // Autoplay can be refused. The next visibility change or tap tries again.
    video.play().catch(() => {})
  }

  const panes = new Set(videos.map(video => video.closest<HTMLElement>('.tab-pane')).filter(pane => pane !== null))
  for (const pane of panes) {
    pane.addEventListener('rox:tab', (event) => {
      const on = (event as CustomEvent<{ on: boolean }>).detail.on

      for (const video of pane.querySelectorAll<HTMLVideoElement>('video[data-play-in-view]')) {
        if (on && visible.has(video))
          play(video)
        else
          video.pause()
      }
    })
  }

  const watcher = new IntersectionObserver((entries) => {
    for (const entry of entries) {
      const video = entry.target as HTMLVideoElement
      if (entry.isIntersecting) {
        visible.add(video)
        play(video)
      }
      else {
        visible.delete(video)
        video.pause()
      }
    }
  }, { rootMargin: '200px 0px' })

  for (const video of videos)
    watcher.observe(video)

  const resume = (): void => {
    if (document.hidden)
      return
    for (const video of visible) {
      if (video.paused)
        play(video)
    }
  }
  document.addEventListener('visibilitychange', resume)
  window.addEventListener('pointerdown', resume)

  // Turned on mid-visit, a loop holds the frame it's on. Bringing the poster
  // back takes a load(), which fetches the whole file again.
  still.addEventListener('change', () => {
    for (const video of videos) {
      if (still.matches)
        video.pause()
      else if (visible.has(video))
        play(video)
    }
  })
}
