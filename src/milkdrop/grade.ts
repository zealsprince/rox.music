// The pass every Milkdrop frame goes through before it reaches the page, after
// rox's own grade (rox-panel-kit/src/grade.rs). Colors: Preset keeps the
// preset's colours, Palette repaints them in two colours of the look, and the
// Theme ground glows on a dark page and prints like ink on a light one. The
// finishes on top are the site's own, one per look that wants one.

import { CELL, STEPS } from '../home/pixels'

export type Finish = 'none' | 'scan' | 'dither' | 'poster' | 'soft' | 'halftone' | 'crunch'

export interface Tone {
  palette: boolean
  finish: Finish
  // sRGB 0..1. The two colours Palette paints with, the ground, and the ink a
  // dithered frame is drawn in.
  accent: [number, number, number]
  highlight: [number, number, number]
  ground: [number, number, number]
  ink: [number, number, number]
  paper: boolean
}

const FINISHES: Finish[] = ['none', 'scan', 'dither', 'poster', 'soft', 'halftone', 'crunch']

const VERTEX = `#version 300 es
out vec2 uv;
void main() {
  vec2 corner = vec2(float((gl_VertexID << 1) & 2), float(gl_VertexID & 2));
  uv = corner;
  gl_Position = vec4(corner * 2.0 - 1.0, 0.0, 1.0);
}`

const FRAGMENT = `#version 300 es
precision highp float;

in vec2 uv;
out vec4 frag;

uniform sampler2D frame;
uniform vec2 texel;
uniform float scale;
uniform int palette;
uniform int finish;
uniform vec3 accent;
uniform vec3 highlight;
uniform vec3 ground;
uniform vec3 ink;
uniform float paper;

vec3 decode(vec3 c) {
  return mix(c / 12.92, pow((c + 0.055) / 1.055, vec3(2.4)), step(0.04045, c));
}

vec3 encode(vec3 c) {
  c = clamp(c, 0.0, 1.0);
  return mix(c * 12.92, 1.055 * pow(c, vec3(1.0 / 2.4)) - 0.055, step(0.0031308, c));
}

vec3 to_lab(vec3 rgb) {
  float l = dot(rgb, vec3(0.4122214708, 0.5363325363, 0.0514459929));
  float m = dot(rgb, vec3(0.2119034982, 0.6806995451, 0.1073969566));
  float s = dot(rgb, vec3(0.0883024619, 0.2817188376, 0.6299787005));
  vec3 r = pow(max(vec3(l, m, s), 0.0), vec3(1.0 / 3.0));
  return vec3(
    dot(r, vec3(0.2104542553, 0.7936177850, -0.0040720468)),
    dot(r, vec3(1.9779984951, -2.4285922050, 0.4505937099)),
    dot(r, vec3(0.0259040371, 0.7827717662, -0.8086757660)));
}

vec3 from_lab(vec3 lab) {
  float l = lab.x + 0.3963377774 * lab.y + 0.2158037573 * lab.z;
  float m = lab.x - 0.1055613458 * lab.y - 0.0638541728 * lab.z;
  float s = lab.x - 0.0894841775 * lab.y - 1.2914855480 * lab.z;
  vec3 c = vec3(l * l * l, m * m * m, s * s * s);
  return vec3(
    dot(c, vec3(4.0767416621, -3.3077115913, 0.2309699292)),
    dot(c, vec3(-1.2684380046, 2.6097574011, -0.3413193965)),
    dot(c, vec3(-0.0041960863, -0.7034186147, 1.7076147010)));
}

// A straight Oklab blend greys out between two hues, so chroma is blended on
// its own and put back.
vec3 mix_lab(vec3 a, vec3 b, float t) {
  vec3 lab = mix(a, b, t);
  float chroma = mix(length(a.yz), length(b.yz), t);
  float now = length(lab.yz);
  return now <= 0.0001 ? lab : vec3(lab.x, lab.yz * (chroma / now));
}

// The two colours as a strip. Metro's flat finish switches between them hard.
vec3 strip(float at) {
  float edge = finish == 3 ? 0.04 : 0.2;
  return mix_lab(to_lab(accent), to_lab(highlight), smoothstep(0.5 - edge, 0.5 + edge, at));
}

// rox's recolour: a coloured pixel takes the colour its hue lands on, walking
// the strip out and back round the hue circle so its ends never meet in a
// seam. A grey pixel takes the strip by its lightness. Its own lightness then
// sets how far from black the colour is drawn, and past the knee it climbs
// toward white.
vec3 recolour(vec3 rgb) {
  vec3 lab = to_lab(rgb);
  float chroma = length(lab.yz);
  float turn = chroma > 0.0001 ? fract((atan(lab.z, lab.y) - 0.5) / 6.28318530718) : 0.0;
  float around = 1.0 - abs(2.0 * turn - 1.0);
  vec3 stop = mix_lab(strip(lab.x), strip(around), smoothstep(0.02, 0.08, chroma));

  float t = clamp(lab.x, 0.0, 1.0);
  if (finish == 3)
    t = (floor(t * 5.0) + 0.5) / 5.0;
  if (t < 0.6)
    return from_lab(stop * (t / 0.6));
  vec3 top = vec3(mix(stop.x, 1.0, 0.7), stop.yz);
  return from_lab(mix(stop, top, (t - 0.6) / 0.4));
}

// rox's print, from Ember: what the light lacks of each channel is soaked out
// of the paper, with a little grey ink under it and more where it runs white.
vec3 print(vec3 lit, vec3 sheet) {
  float peak = max(lit.r, max(lit.g, lit.b));
  float strength = pow(peak / (peak + 0.6), 0.7);
  vec3 hue = lit / max(peak, 0.0001);
  float hot = smoothstep(0.6, 1.0, strength);
  vec3 soak = (1.0 - hue) * strength * 2.6;
  float colourless = min(lit.r, min(lit.g, lit.b)) / max(peak, 0.0001);
  float neutral = 1.4 * colourless * colourless * strength * (1.0 - hot);
  float grey = strength * 0.12 + 1.6 * hot * hot + neutral;
  return sheet * exp(-(soak + vec3(grey)));
}

float luma(vec3 c) {
  return dot(c, vec3(0.2126, 0.7152, 0.0722));
}

float bayer(vec2 p) {
  ivec2 i = ivec2(mod(p, 4.0));
  int m[16] = int[16](0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5);
  return (float(m[i.y * 4 + i.x]) + 0.5) / 16.0;
}

// The same pattern nested once more, for 64 steps in place of 16.
float bayer8(vec2 p) {
  ivec2 i = ivec2(mod(floor(p / 4.0), 2.0));
  int m[4] = int[4](0, 2, 3, 1);
  return bayer(p) + (float(m[i.y * 2 + i.x]) - 1.5) / 64.0;
}

vec3 read() {
  if (finish != 4)
    return decode(texture(frame, uv).rgb);

  // Diffuse's soft finish: a small disc of taps around the pixel.
  vec3 sum = decode(texture(frame, uv).rgb) * 2.0;
  for (int i = 0; i < 6; i++) {
    float a = float(i) * 1.0471976;
    sum += decode(texture(frame, uv + vec2(cos(a), sin(a)) * texel * 2.5 * scale).rgb);
  }
  return sum / 8.0;
}

void main() {
  vec3 lit = read();
  if (palette == 1)
    lit = recolour(lit);
  lit = clamp(lit, 0.0, 1.0);

  // Phosphor's scanlines, about one every three CSS pixels.
  if (finish == 1) {
    float row = fract(gl_FragCoord.y / (3.0 * scale));
    lit *= mix(0.45, 1.0, smoothstep(0.0, 0.35, row) * smoothstep(1.0, 0.65, row));
  }

  // Critters: two inks, ordered dither on two-pixel cells. The light in the
  // frame decides where ink goes, on either ground.
  if (finish == 2) {
    float cell = max(floor(2.0 * scale + 0.5), 1.0);
    float on = step(bayer(floor(gl_FragCoord.xy / cell)), smoothstep(0.12, 0.8, luma(lit)));
    frag = vec4(encode(mix(ground, ink, on)), 1.0);
    return;
  }

  // Critters' footage: the same inks and cells. Ember is mostly dark, and the
  // curve above drops 86% of it to bare ground, so this one opens the shadows.
  if (finish == 5) {
    float cell = max(floor(2.0 * scale + 0.5), 1.0);
    float tone = clamp((sqrt(luma(lit)) - 0.08) / 0.82, 0.0, 1.0);
    float on = step(bayer8(floor(gl_FragCoord.xy / cell)), tone);
    frag = vec4(encode(mix(ground, ink, on)), 1.0);
    return;
  }

  // Print compresses brightness into how much ink lands, so a frame that's
  // light all over comes out one flat tint. Spreading its range first keeps
  // the preset's structure on paper.
  if (paper > 0.5)
    lit = pow(smoothstep(0.0, 0.8, lit), vec3(1.4));

  vec3 glowing = 1.0 - (1.0 - ground) * (1.0 - lit);
  vec3 shown = paper > 0.5 ? print(lit, ground) : glowing;

  vec3 colour = encode(shown);

  // Llama: rox's Crunch. The canvas is already one pixel to a cell. Stepping
  // away from the ground keeps an empty frame free of specks.
  if (finish == 6) {
    vec3 base = encode(ground);
    colour = clamp(base + floor((colour - base) * ${STEPS.toFixed(1)} + bayer(gl_FragCoord.xy)) / ${STEPS.toFixed(1)}, 0.0, 1.0);
  }

  frag = vec4(colour, 1.0);
}`

function compile(gl: WebGL2RenderingContext, type: number, source: string): WebGLShader | null {
  const shader = gl.createShader(type)
  if (!shader)
    return null

  gl.shaderSource(shader, source)
  gl.compileShader(shader)
  if (!gl.getShaderParameter(shader, gl.COMPILE_STATUS)) {
    console.warn('milkdrop:', gl.getShaderInfoLog(shader))
    return null
  }

  return shader
}

function linear(c: [number, number, number]): [number, number, number] {
  return c.map(v => v <= 0.04045 ? v / 12.92 : ((v + 0.055) / 1.055) ** 2.4) as [number, number, number]
}

export interface Grade {
  draw: (source: HTMLCanvasElement, tone: Tone, scale: number) => void
}

export function createGrade(canvas: HTMLCanvasElement): Grade | null {
  const gl = canvas.getContext('webgl2', { alpha: false, antialias: false, depth: false, stencil: false, powerPreference: 'low-power' })
  if (!gl)
    return null

  const vertex = compile(gl, gl.VERTEX_SHADER, VERTEX)
  const fragment = compile(gl, gl.FRAGMENT_SHADER, FRAGMENT)
  const program = gl.createProgram()
  if (!vertex || !fragment || !program)
    return null

  gl.attachShader(program, vertex)
  gl.attachShader(program, fragment)
  gl.linkProgram(program)
  if (!gl.getProgramParameter(program, gl.LINK_STATUS)) {
    console.warn('milkdrop:', gl.getProgramInfoLog(program))
    return null
  }

  gl.useProgram(program)
  const at = (name: string): WebGLUniformLocation | null => gl.getUniformLocation(program, name)
  const u = {
    texel: at('texel'),
    scale: at('scale'),
    palette: at('palette'),
    finish: at('finish'),
    accent: at('accent'),
    highlight: at('highlight'),
    ground: at('ground'),
    ink: at('ink'),
    paper: at('paper'),
  }

  const texture = gl.createTexture()
  gl.activeTexture(gl.TEXTURE0)
  gl.bindTexture(gl.TEXTURE_2D, texture)
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR)
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR)
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE)
  gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE)
  gl.uniform1i(at('frame'), 0)

  // The source canvas is drawn top-down; flipping on upload keeps uv the
  // right way up.
  gl.pixelStorei(gl.UNPACK_FLIP_Y_WEBGL, true)

  function draw(source: HTMLCanvasElement, tone: Tone, scale: number): void {
    // Crunch draws one pixel to a cell, and the page scales it up unsmoothed.
    const cell = tone.finish === 'crunch' ? CELL * scale : 1
    const width = Math.max(1, Math.round(source.width / cell))
    const height = Math.max(1, Math.round(source.height / cell))
    if (canvas.width !== width || canvas.height !== height) {
      canvas.width = width
      canvas.height = height
    }

    gl!.viewport(0, 0, canvas.width, canvas.height)
    gl!.texImage2D(gl!.TEXTURE_2D, 0, gl!.RGBA, gl!.RGBA, gl!.UNSIGNED_BYTE, source)

    gl!.uniform2f(u.texel, 1 / canvas.width, 1 / canvas.height)
    gl!.uniform1f(u.scale, scale)
    gl!.uniform1i(u.palette, tone.palette ? 1 : 0)
    gl!.uniform1i(u.finish, FINISHES.indexOf(tone.finish))
    gl!.uniform3fv(u.accent, linear(tone.accent))
    gl!.uniform3fv(u.highlight, linear(tone.highlight))
    gl!.uniform3fv(u.ground, linear(tone.ground))
    gl!.uniform3fv(u.ink, linear(tone.ink))
    gl!.uniform1f(u.paper, tone.paper ? 1 : 0)
    gl!.drawArrays(gl!.TRIANGLES, 0, 3)
  }

  return { draw }
}
