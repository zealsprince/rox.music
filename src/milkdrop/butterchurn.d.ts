// The part of Butterchurn 2's API the figure uses. The package ships no types.
declare module 'butterchurn' {
  interface AudioLevels {
    timeByteArray: Uint8Array
    timeByteArrayL: Uint8Array
    timeByteArrayR: Uint8Array
  }

  interface Visualizer {
    loadPreset: (preset: object, blendSeconds: number) => void
    setRendererSize: (width: number, height: number) => void
    render: (options?: { audioLevels?: AudioLevels, elapsedTime?: number }) => void
  }

  const butterchurn: {
    createVisualizer: (
      context: AudioContext | null,
      canvas: HTMLCanvasElement,
      options: { width: number, height: number, pixelRatio?: number, textureRatio?: number },
    ) => Visualizer
  }

  export default butterchurn
}
