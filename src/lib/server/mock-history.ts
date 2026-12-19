import type { Sample } from '$lib/downloads'
import { CHANNELS } from '$data/channels'

/**
 * Synthetic snapshot history for dev. Callers gate this on `dev`: it must never
 * reach a published page.
 *
 *   ROX_MOCK_HISTORY=1 npm run dev     # DEFAULT_WEEKS
 *   ROX_MOCK_HISTORY=10 npm run dev    # 10 weeks
 *
 * Four or more is a week count, anything else is just an on switch.
 */

const DEFAULT_WEEKS = 30

const DAILY_RATE: Record<string, number> = {
  'linux-archive': 2.2,
  'linux-alt': 0.4,
  'macos-archive': 1.3,
  'windows-archive': 6.5,
  'windows-alt': 1.1,
}

export function mockWeeks(value: string): number {
  const requested = Number(value)
  return Number.isFinite(requested) && requested >= 4 ? Math.floor(requested) : DEFAULT_WEEKS
}

export function mockHistory(today: string, weeks: number): Sample[] {
  // An LCG rather than Math.random, so every run draws the same history.
  let seed = 20260830
  const random = (): number => {
    seed = (seed * 1103515245 + 12345) % 2147483648
    return seed / 2147483648
  }

  const days = weeks * 7
  const start = new Date(`${today}T00:00:00Z`)
  start.setUTCDate(start.getUTCDate() - days)

  const running: Record<string, number> = {}
  for (const channel of CHANNELS)
    running[channel.id] = 0

  const samples: Sample[] = []

  for (let day = 0; day <= days; day++) {
    const at = new Date(start)
    at.setUTCDate(at.getUTCDate() + day)

    // A release every ten days, with a few days of raised traffic after it.
    const sinceRelease = day % 10
    const spike = sinceRelease === 0 ? 4.5 : sinceRelease < 3 ? 2 : 1
    const growth = 1 + (day / days) * 0.8

    for (const channel of CHANNELS) {
      const rate = (DAILY_RATE[channel.id] ?? 1) * spike * growth
      running[channel.id] += Math.round(rate * (0.5 + random()))
    }

    samples.push({
      date: at.toISOString().slice(0, 10),
      total: Object.values(running).reduce((sum, n) => sum + n, 0),
      channels: { ...running },
    })
  }

  return samples
}
