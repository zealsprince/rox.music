import { program } from './program'

// Each row contains the last visible point, ink index and opacity, followed
// by the heights from right to left. Both renderers use the same samples.
export const HEADER = 3

const VERTEX = `#version 300 es
uniform highp sampler2D field;
uniform vec2 resolution;
uniform vec4 ink[3];
uniform float thickness;
out vec4 colour;
out float offset;
flat out int dotted;

float sampleAt(int i) {
  return texelFetch(field, ivec2(i, gl_InstanceID), 0).r;
}

void main() {
  int last = int(sampleAt(0));
  int pen = int(sampleAt(1));
  int steps = textureSize(field, 0).x - 4;
  int point = min(gl_VertexID / 2, last);
  float u = 1.0 - float(point) / float(steps);
  float y = sampleAt(point + 3);

  // A strip wide enough for the steeper of the two adjoining segments,
  // including a pixel of coverage for antialiasing.
  float left = sampleAt(min(point + 1, last) + 3);
  float right = sampleAt(max(point - 1, 0) + 3);
  float slope = max(abs(left - y), abs(right - y)) * resolution.y * float(steps) / resolution.x;
  float halfWidth = (thickness * 0.5 + 0.5) * sqrt(1.0 + slope * slope);
  offset = (gl_VertexID & 1) == 0 ? -halfWidth : halfWidth;
  gl_Position = vec4(2.0 * u - 1.0, 1.0 - 2.0 * (y + offset / resolution.y), 0.0, 1.0);
  colour = ink[pen];
  colour.a *= sampleAt(2) * min(1.0, 0.85 + 0.3 * u);
  dotted = pen == 2 ? 1 : 0;
}`

const FRAGMENT = `#version 300 es
precision highp float;
uniform float thickness;
uniform float period;
uniform bool hard;
in vec4 colour;
in float offset;
flat in int dotted;
out vec4 pixel;

void main() {
  // Convert vertical distance to perpendicular distance without relying
  // on the platform's line width or multisampling support.
  float slope = dFdx(offset);
  float dist = abs(offset) * inversesqrt(1.0 + slope * slope);
  if (dotted == 1) {
    float x = abs(fract(gl_FragCoord.x / period) - 0.5) * period;
    dist = length(vec2(max(0.0, x - period * 0.125), dist));
  }
  float cover = hard ? step(dist, thickness * 0.5) : clamp(0.5 + thickness * 0.5 - dist, 0.0, 1.0);
  float alpha = colour.a * cover;
  pixel = vec4(colour.rgb * alpha, alpha);
}`

interface Renderer {
  canvas: HTMLCanvasElement
  // `hard` drops the antialiasing, for a canvas with a pixel to each cell.
  setup: (dpr: number, inks: number[][], hard: boolean) => void
  draw: () => void
}

// Upload one reusable height field and draw every contour in one call.
export function accelerated(field: Float32Array, rows: number): Renderer | null {
  const canvas = document.createElement('canvas')
  const gl = canvas.getContext('webgl2', {
    depth: false,
    antialias: false,
    failIfMajorPerformanceCaveat: true,
    powerPreference: 'low-power',
  })
  if (!gl)
    return null
  const linked = program(gl, VERTEX, FRAGMENT)
  if (!linked)
    return null

  const stride = field.length / rows
  gl.useProgram(linked)
  gl.enable(gl.BLEND)
  gl.blendFunc(gl.ONE, gl.ONE_MINUS_SRC_ALPHA)
  gl.bindTexture(gl.TEXTURE_2D, gl.createTexture())
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.NEAREST)
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.NEAREST)
  gl.texStorage2D(gl.TEXTURE_2D, 1, gl.R32F, stride, rows)

  const resolution = gl.getUniformLocation(linked, 'resolution')
  const thickness = gl.getUniformLocation(linked, 'thickness')
  const period = gl.getUniformLocation(linked, 'period')
  const ink = gl.getUniformLocation(linked, 'ink[0]')
  const crisp = gl.getUniformLocation(linked, 'hard')
  return {
    canvas,
    setup(dpr, inks, hard) {
      gl.viewport(0, 0, canvas.width, canvas.height)
      gl.uniform2f(resolution, canvas.width, canvas.height)
      gl.uniform1f(thickness, dpr > 1.4 ? 0.8 * dpr : 1)
      // A dot needs whole pixels to land on, one lit in three.
      gl.uniform1f(period, hard ? 3 : 4 * dpr)
      gl.uniform1i(crisp, hard ? 1 : 0)
      gl.uniform4fv(ink, inks.flat())
    },
    draw() {
      gl.clear(gl.COLOR_BUFFER_BIT)
      gl.texSubImage2D(gl.TEXTURE_2D, 0, 0, 0, stride, rows, gl.RED, gl.FLOAT, field)
      gl.drawArraysInstanced(gl.TRIANGLE_STRIP, 0, (stride - HEADER) * 2, rows)
    },
  }
}

// On software renderers use fewer segments and let the 2D canvas stroke them.
export function fallback(field: Float32Array, rows: number): Renderer | null {
  const canvas = document.createElement('canvas')
  const ctx = canvas.getContext('2d')
  if (!ctx)
    return null

  const stride = field.length / rows
  const steps = stride - HEADER - 1
  let gradients: CanvasGradient[]
  let dots: number[]
  return {
    canvas,
    setup(dpr, inks, hard) {
      ctx.lineWidth = dpr > 1.4 ? 0.8 * dpr : 1
      ctx.lineJoin = ctx.lineCap = 'round'
      dots = hard ? [1, 2] : [dpr, 3 * dpr]
      gradients = inks.map(([r, g, b, alpha]) => {
        const gradient = ctx.createLinearGradient(0, 0, canvas.width, 0)
        const rgb = [r, g, b].map(v => Math.round(v * 255)).join(',')
        gradient.addColorStop(0, `rgba(${rgb},${0.85 * alpha})`)
        gradient.addColorStop(0.5, `rgba(${rgb},${alpha})`)
        return gradient
      })
    },
    draw() {
      const { width, height } = canvas
      ctx.clearRect(0, 0, width, height)
      for (let row = 0; row < field.length; row += stride) {
        const count = field[row]
        if (!count)
          continue
        const ink = field[row + 1]
        ctx.strokeStyle = gradients[ink]
        ctx.globalAlpha = field[row + 2]
        ctx.setLineDash(ink === 2 ? dots : [])
        ctx.beginPath()
        ctx.moveTo(width, height * field[row + HEADER])
        for (let i = 2; i < count; i += 2)
          ctx.lineTo(width * (1 - i / steps), height * field[row + HEADER + i])
        ctx.lineTo(width * (1 - count / steps), height * field[row + HEADER + count])
        ctx.stroke()
      }
    },
  }
}
