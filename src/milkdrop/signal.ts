// A song that never makes a sound. Milkdrop reads its music as 1024 bytes of
// waveform a frame, centred on 128, for both channels and their mix. This
// writes those bytes from a few formulas: a kick on every beat, a hat
// between them, a bass line and a chord that change each bar, and a build
// into a louder section every eight bars. Nothing here touches Web Audio.

const SIZE = 1024
const RATE = 44100
const BPM = 122
const BEAT = 60 / BPM
const BAR = BEAT * 4
const TAU = Math.PI * 2

// A minor progression, one chord a bar, as frequencies of its three notes.
const CHORDS = [
  [220, 261.63, 329.63],
  [174.61, 220, 261.63],
  [196, 246.94, 293.66],
  [164.81, 207.65, 246.94],
]

const BASS = [55, 43.65, 49, 41.2]

export interface Levels {
  timeByteArray: Uint8Array
  timeByteArrayL: Uint8Array
  timeByteArrayR: Uint8Array
}

// Cheap repeatable noise from a sample's index, so the hats stay the same
// whichever frame reads them.
function noise(n: number): number {
  const x = Math.sin(n * 12.9898) * 43758.5453
  return (x - Math.floor(x)) * 2 - 1
}

export function createSignal(): { levels: Levels, write: (seconds: number) => Levels } {
  const levels: Levels = {
    timeByteArray: new Uint8Array(SIZE),
    timeByteArrayL: new Uint8Array(SIZE),
    timeByteArrayR: new Uint8Array(SIZE),
  }

  function write(seconds: number): Levels {
    const bar = Math.floor(seconds / BAR)
    const chord = CHORDS[bar % CHORDS.length]
    const root = BASS[bar % BASS.length]

    // Eight bars to a section. The last two build, and the first beat after
    // them lands hard.
    const inSection = (seconds % (BAR * 8)) / (BAR * 8)
    const build = Math.max(0, (inSection - 0.75) / 0.25)
    const drop = inSection < 1 / 32 ? 1.4 : 1

    for (let i = 0; i < SIZE; i++) {
      const t = seconds - (SIZE - i) / RATE
      const sample = Math.floor(t * RATE)
      const intoBeat = ((t % BEAT) + BEAT) % BEAT
      const offBeat = ((t + BEAT / 2) % BEAT + BEAT) % BEAT

      // The kick: a sine that falls from 120 Hz to 45 Hz as it fades.
      const kickPitch = 45 + 75 * Math.exp(-intoBeat * 30)
      const kick = Math.sin(TAU * kickPitch * intoBeat) * Math.exp(-intoBeat * 7) * drop

      // The hat: the difference of two neighbouring noise samples is mostly
      // treble. It opens up through the build.
      const hatDecay = 40 - 22 * build
      const hat = (noise(sample) - noise(sample - 1)) * 0.5 * Math.exp(-offBeat * hatDecay)

      const bass = Math.sin(TAU * root * t) * (0.55 + 0.25 * Math.sin(TAU * t / BEAT))

      // The chord swells over each bar, a little wider in the right channel.
      const swell = 0.5 - 0.5 * Math.cos(TAU * ((t % BAR) / BAR))
      let left = 0
      let right = 0
      for (const note of chord) {
        left += Math.sin(TAU * note * t)
        right += Math.sin(TAU * note * 1.003 * t + 0.6)
      }
      left *= swell * 0.16
      right *= swell * 0.16

      // A riser under the build.
      const riser = build * 0.3 * Math.sin(TAU * (400 + 1600 * build) * t)

      const mid = kick * 0.62 + bass * 0.22 + riser
      const l = mid + left + hat * 0.34
      const r = mid + right + hat * 0.22

      levels.timeByteArrayL[i] = byte(l)
      levels.timeByteArrayR[i] = byte(r)
      levels.timeByteArray[i] = byte((l + r) / 2)
    }

    return levels
  }

  return { levels, write }
}

function byte(value: number): number {
  return Math.max(0, Math.min(255, Math.round(128 + value * 96)))
}
