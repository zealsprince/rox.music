import type { Rgb } from './colour'
import { still, whileActive } from './active'
import { pixel } from './colour'
import { CELL, STEPS } from './pixels'
import { program } from './program'

// Each workspace gets a lens, sampled from its own capture.
const MAX_DPR = 2

// Pick out the artwork, waveform or spectrum in each workspace. Coordinates
// are fractions of the original capture, measured from the upper left.
// The last field selects the corresponding branch in optic().
const FOCUS: Record<string, [number, number, number]> = {
  default: [0.22, 0.23, 0],
  foobar: [0.22, 0.72, 1],
  catrox: [0.32, 0.46, 2],
  llama: [0.19, 0.7, 3],
  metro: [0.54, 0.45, 4],
  phosphor: [0.35, 0.79, 5],
  critters: [0.49, 0.4, 6],
  evergreen: [0.54, 0.56, 7],
  diffuse: [0.39, 0.5, 8],
}

const VERTEX = `#version 300 es
void main() {
  vec2 corner = vec2(float((gl_VertexID << 1) & 2), float(gl_VertexID & 2));
  gl_Position = vec4(corner * 2.0 - 1.0, 0.0, 1.0);
}`

const FRAGMENT = `#version 300 es
precision highp float;

uniform sampler2D screen;
uniform sampler2D previous;
uniform vec2 resolution;
uniform vec2 center;
uniform vec4 crop;
uniform float radius;
uniform vec3 look;
uniform int effect;
uniform bool lightMode;
uniform float clock;
uniform float progress;
uniform float cell;

out vec4 frag;

vec3 sampleAt(vec2 p, float bias) {
  return textureLod(screen, crop.xy + p * crop.zw / resolution, bias).rgb;
}

vec3 refractAt(vec2 p, vec2 spread, float blur) {
  vec2 at = center + p * radius;
  vec2 shift = spread * radius;
  return vec3(sampleAt(at + shift, blur).r, sampleAt(at, blur).g, sampleAt(at - shift, blur).b);
}

float bayer(vec2 at) {
  ivec2 i = ivec2(mod(at, 4.0));
  int m[16] = int[16](0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5);
  return (float(m[i.y * 4 + i.x]) + 0.5) / 16.0;
}

// Llama's cover, rebuilt from the skin's beveled buttons. A swell runs out from
// the middle of the lens, and the blocks it passes over split down to single
// pixels and merge again. They sit on the page's grid, so they hold still
// while the lens moves over them.
vec3 blocks(vec2 p) {
  vec2 at = floor((center + p * radius) / cell);
  float size = 16.0;
  vec2 block;
  for (int i = 0; i < 4; i++) {
    block = floor(at / size);
    vec2 middle = ((block + 0.5) * size * cell - center) / radius;
    float jitter = fract(sin(dot(block, vec2(12.9898, 78.233)) + size) * 43758.5453);
    float swell = 0.5 + 0.5 * sin(4.2 * length(middle) - 0.9 * clock);
    float coarse = 0.7 * swell + 0.3 * jitter;
    if (size < 3.0 || coarse > 0.3 + 0.025 * size)
      break;
    size *= 0.5;
  }
  if (size < 3.0)
    return sampleAt((at + 0.5) * cell, 0.0);

  float texels = size * cell * crop.z / resolution.x * float(textureSize(screen, 0).x);
  vec3 c = sampleAt((block + 0.5) * size * cell, max(0.0, log2(texels) - 1.0));

  vec2 q = at - block * size;
  if (q.x < 0.5 || q.y < 0.5)
    return mix(c, vec3(1.0), 0.32);
  if (q.x > size - 1.5 || q.y > size - 1.5)
    return c * 0.45;
  return c;
}

vec3 optic(vec2 p, float r, float aa) {
  vec2 normal = p / max(0.0001, r);
  float bevel = smoothstep(0.56, 1.0, r);
  vec2 light = normalize(vec2(-0.8, -0.52) + center / resolution - 0.5);
  float facing = dot(normal, light);
  float glint = pow(abs(facing), 5.0);
  float angle = atan(p.y, p.x + 0.00001);

  if (effect == 1) {
    // Foobar. Pull the narrow library columns through vertical fluted glass.
    float x = fract(p.x * 4.5 + 0.5) - 0.5;
    vec2 at = p * 0.78 + vec2(x * 0.34, -p.y * (0.2 - x*x));
    vec3 c = refractAt(at, vec2(x * 0.06, 0.0), 0.45);
    float highlight = exp(-95.0 * (x + 0.32) * (x + 0.32));
    return c * (0.92 - x * 0.5) + look * (0.1 + 0.29 * highlight + 0.1 * bevel);
  }
  if (effect == 2) {
    // CaTRoX. A disc with a clear hub and a pair of moving spectral fans.
    float a = angle + 0.35 * sin(clock * 0.75);
    vec3 spectrum = 0.5 + 0.5 * cos(13.0 * a + 3.0 * r + vec3(0, 2, 4));
    float fan = pow(abs(cos(a + 0.7)), 7.0);
    float grooves = 0.5 + 0.5 * sin(r * 258.0);
    vec3 c = refractAt(p * 0.69, normal * 0.013, 0.3);
    float disc = smoothstep(0.17, 0.19, r);
    vec3 sheen = spectrum * fan * 0.65 + vec3(0.09 * grooves + 0.1);
    return mix(c, c * 0.74 + sheen, disc) + vec3(0.7) * (1.0 - smoothstep(0.0, aa, abs(r - 0.18)));
  }
  if (effect == 3) {
    // Llama. The cover in the skin's own blocks.
    return blocks(p) * 1.1;
  }
  if (effect == 4) {
    // Metro. Each tile has its own focal length and catches light on two sides.
    vec2 cell = floor(p * 2.5 + 0.5);
    vec2 q = p * 2.5 - cell;
    float depth = 0.5 + 0.5 * sin(dot(cell, vec2(2.3, 1.6)) + clock);
    vec2 at = (cell * 0.88 + q * (0.8 - depth * 0.52)) / 2.5;
    vec3 c = refractAt(at, q * 0.035, 0.2);
    float edge = smoothstep(0.46, 0.5, max(abs(q.x), abs(q.y)));
    return c * (0.72 + depth * 0.48) + mix(look, vec3(1.0,0.16,0.53), depth) * (edge * 0.58 + 0.05);
  }
  if (effect == 5) {
    // Phosphor. A curved CRT with distinct raster lines and a travelling glow.
    vec2 at = p * (0.56 + 0.33 * r*r);
    vec3 c = refractAt(at, vec2(0.009, 0.0), 0.0);
    float value = dot(c, vec3(0.22,0.67,0.11));
    float raster = 0.73 + 0.27 * cos(p.y * min(300.0, radius * 1.9));
    float beam = max(0.0, 1.0 - abs(p.y - 1.5 * sin(0.85 * clock)) * 3.0);
    float glow = sampleAt(center + at * radius, 3.0).g;
    if (lightMode) { value = 1.0 - value; glow = 1.0 - glow; }
    return look * (value * 1.6 + glow * 0.57 + 0.055 + beam * 0.2) * raster;
  }
  if (effect == 6) {
    // Critters. Bend a one-bit dot screen around the music.
    vec2 q = p + 0.105 * vec2(sin(p.y * 6.0 + clock), cos(p.x * 5.0 - clock));
    vec2 grid = mat2(0.8,0.6,-0.6,0.8) * q * 21.0;
    vec2 cell = fract(grid) - 0.5;
    vec2 at = q - mat2(0.8,-0.6,0.6,0.8) * cell / 21.0;
    float ink = sampleAt(center + at * radius * 0.73, 2.7).g;
    float dotSize = sqrt(ink) * 0.6;
    return vec3(1.0 - smoothstep(dotSize - 0.07, dotSize + 0.07, length(cell)));
  }
  if (effect == 7) {
    // Evergreen. Rings spread from the point of contact like water ripples.
    float phase = 19.0 * r - 1.9 * clock + 0.7 * sin(angle * 3.0 + clock) * r;
    float wave = sin(phase);
    vec2 at = p * 0.84 + normal * 0.092 * wave * smoothstep(0.0, 0.24, r);
    vec3 c = refractAt(at, normal * 0.012 * wave, 0.34);
    return c + look * (0.05 + 0.27 * pow(0.5 + 0.5 * cos(phase), 9.0));
  }
  if (effect == 8) {
    // Diffuse. Soft album-colour light scattered through a liquid lens.
    float fog = smoothstep(-0.38, 0.97, p.y);
    vec3 c = refractAt(p * (0.78 - 0.38 * bevel), p * bevel * 0.065, 0.2 + 4.6 * fog);
    vec3 wash = sampleAt(center + p * radius * 0.72, 6.2);
    return c * (lightMode ? 0.67 : 1.0) + wash * (lightMode ? 0.2 : 0.46) + look * (0.12 * fog + 0.34 * glint * bevel);
  }

  // Default. A clear magnifier in the middle, six stepped facets at the rim.
  float slope = fract(max(0.0, r - 0.58) / 0.07);
  float bend = 0.61 + 0.19 * r * r + bevel * (slope - 0.5) * 0.21;
  vec3 color = refractAt(p * bend, normal * (0.004 * r + bevel * 0.028), 1.2 * bevel);
  float edge = 1.0 - smoothstep(0.0, aa / 0.07, min(slope, 1.0 - slope));
  color *= 1.0 - bevel * (0.12 + 0.35 * slope);
  color += look * bevel * (0.07 + 0.26 * glint + 0.17 * edge);
  color += mix(look, vec3(1.0), 0.75) * edge * bevel * glint * 0.7;
  float reflection = dot(p, light) - 0.65;
  return color + vec3(0.09) * exp(-reflection * reflection * 45.0);
}

void main() {
  vec2 px = vec2(gl_FragCoord.x, resolution.y - gl_FragCoord.y);
  // On Llama the whole picture is drawn one sample to a skin pixel.
  if (effect == 3)
    px = (floor(px / cell) + 0.5) * cell;
  vec2 uv = px / resolution;
  vec2 p = (px - center) / radius;
  float r = length(p);
  float aa = 1.25 / radius;
  if (effect == 4 || effect == 5) {
    vec2 q = p * p;
    r = sqrt(sqrt(dot(q, q)));
  }
  if (effect == 6 || effect == 8)
    r *= 1.0 + 0.075 * sin(5.0 * p.x + clock) * cos(5.0 * p.y - clock);

  // Soften and scatter the image before it reaches the edge of the stage.
  vec2 q = uv * 2.0 - 1.0;
  float edge = max(abs(q.x), abs(q.y));
  float distanceToEdge = length(q) + 0.09 * sin(q.y * 5.0 + clock * 0.22) * sin(q.x * 4.0);
  float haze = smoothstep(0.42, 1.0, distanceToEdge);
  float fall = (1.0 - smoothstep(0.48, 1.11, distanceToEdge)) * (1.0 - smoothstep(0.83, 1.0, edge));
  fall = max(fall, (1.0 - smoothstep(0.85, 1.0, edge)) * (1.0 - smoothstep(1.0, 1.17, r)));
  vec3 bg = lightMode ? vec3(1.0) : vec3(5.0 / 255.0);
  vec2 flutter = vec2(sin(q.y * 7.0 + clock * 0.31), cos(q.x * 6.0 - clock * 0.27));
  vec3 scene = sampleAt(px + radius * 0.14 * flutter * haze * haze, haze * 5.0);
  vec3 mist = lightMode ? mix(bg, look, 0.1) : scene * 0.33 + look * 0.06;
  scene = mix(scene, mist, haze);
  float rim = 1.0 - smoothstep(1.0, 1.21, r);
  scene *= lightMode ? 1.0 - 0.16 * rim : 0.94 - 0.48 * rim;

  if (r <= 1.0 + aa) {
    vec3 c = optic(p, r, aa);
    // Roll off highlights on bright paper and white album art.
    vec3 bright = max(c - 0.74, 0.0);
    c = min(c, vec3(0.74)) + 0.26 * bright / (bright + 0.26);
    c += mix(look, vec3(1.0), 0.72) * smoothstep(0.988, 1.0, r);
    scene = mix(c, scene, smoothstep(1.0 - aa, 1.0 + aa, r));
  }
  scene = mix(bg, scene, fall);

  // rox's Crunch, stepping away from the page's own ground so the empty part
  // stays free of specks.
  if (effect == 3)
    scene = bg + floor((scene - bg) * ${STEPS.toFixed(1)} + bayer(floor(px / cell))) / ${STEPS.toFixed(1)};

  // Let the new workspace emerge from the lens, then spread to the edges.
  if (progress < 1.0) {
    float delay = clamp(0.17 * r + 0.04 * sin(p.x * 3.6 + p.y), 0.0, 0.55);
    float blend = smoothstep(delay, delay + 0.45, progress);
    vec3 last = texture(previous, gl_FragCoord.xy / resolution).rgb;
    scene = mix(last, scene, blend);
  }
  frag = vec4(scene, 1.0);
}`

interface Pane {
  x: number
  y: number
}

// Any CSS colour to 0..1 RGB, by letting a canvas parse it.
function rgb(css: string): Rgb {
  const probe = document.createElement('canvas').getContext('2d')
  if (!probe)
    return [1, 1, 1]

  return pixel(probe, css || '#fff')
}

// The same source rectangle drives the CSS image and the texture. The
// fallback stays visible if a browser cannot create or loses its GL context.
export function wireGlass(): void {
  const root = document.querySelector<HTMLElement>('[data-glass]')
  const tab = root?.closest('.tab-pane')
  const hand = root?.querySelector<HTMLElement>('[data-glass-hand]')
  if (!root || !hand || !tab)
    return

  const canvas = document.createElement('canvas')
  const uniforms: Record<string, WebGLUniformLocation | null> = {}
  let gl: WebGL2RenderingContext | null = null
  let initialized = false
  let request = ''
  let source: HTMLImageElement | null = null
  let focus = FOCUS.default
  let offsetX = 0
  let offsetY = 0
  let width = 0
  let height = 0
  let frame = 0
  let last = 0
  let clock = 0
  let progress = 1
  const lens: Pane = { x: 0.39, y: 0.5 }
  let aim: Pane | null = null
  let grab: { id: number, dx: number, dy: number } | null = null

  const sight = whileActive(root, update)

  function init(): void {
    initialized = true
    const ctx = canvas.getContext('webgl2', { alpha: false, antialias: false, depth: false, powerPreference: 'low-power' })
    const linked = ctx && program(ctx, VERTEX, FRAGMENT)
    if (!ctx || !linked)
      return

    gl = ctx
    gl.useProgram(linked)
    for (const name of ['resolution', 'center', 'radius', 'look', 'crop', 'effect', 'lightMode', 'clock', 'previous', 'progress', 'cell'])
      uniforms[name] = gl.getUniformLocation(linked, name)
    gl.activeTexture(gl.TEXTURE1)
    gl.bindTexture(gl.TEXTURE_2D, gl.createTexture())
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR)
    gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, 1, 1, 0, gl.RGBA, gl.UNSIGNED_BYTE, null)
    gl.uniform1i(uniforms.previous, 1)
    gl.activeTexture(gl.TEXTURE0)
    gl.bindTexture(gl.TEXTURE_2D, gl.createTexture())
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR_MIPMAP_LINEAR)
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE)
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE)
    canvas.setAttribute('aria-hidden', 'true')
    root!.insertBefore(canvas, hand!)
    canvas.addEventListener('webglcontextlost', () => {
      gl = null
      canvas.remove()
      root!.classList.remove('lit')
      resize()
      update()
    })
  }

  function resize(): void {
    if (!source)
      return
    width = root!.clientWidth
    height = root!.clientHeight
    if (!width || !height)
      return

    const scale = 1.76 * Math.max(width / source.naturalWidth, height / source.naturalHeight)
    const w = width / (scale * source.naturalWidth)
    const h = height / (scale * source.naturalHeight)
    const x = Math.max(0, Math.min(1 - w, focus[0] - w / 2))
    const y = Math.max(0, Math.min(1 - h, focus[1] - h / 2))

    if (gl) {
      const dpr = Math.min(devicePixelRatio, MAX_DPR)
      canvas.width = Math.round(width * dpr)
      canvas.height = Math.round(height * dpr)
      gl.viewport(0, 0, canvas.width, canvas.height)
      gl.uniform2f(uniforms.resolution, canvas.width, canvas.height)
      gl.uniform4f(uniforms.crop, x, y, w, h)
      gl.uniform1f(uniforms.cell, Math.max(1, Math.round(CELL * dpr)))
      gl.uniform1f(uniforms.radius, Math.min(canvas.width, canvas.height) * 0.39)
    }
    else {
      // A second, magnified copy of the same crop follows the pointer on
      // machines without WebGL. No animation loop needed for this version.
      source.style.cssText = `width:${100 / w}%;height:${100 / h}%;left:${-100 * x / w}%;top:${-100 * y / h}%`
      if (!source.parentNode)
        root!.insertBefore(source, hand!)
      hand!.style.backgroundImage = `url("${source.src}")`
      hand!.style.backgroundSize = `${width / w * 1.6}px ${height / h * 1.6}px`
      offsetX = x * width / w
      offsetY = y * height / h
    }
    draw()
  }

  function draw(): void {
    if (!width || !height)
      return
    hand!.style.transform = `translate(${(lens.x - 0.5) * width}px,${(lens.y - 0.5) * height}px)`
    if (gl) {
      gl.uniform2f(uniforms.center, lens.x * canvas.width, lens.y * canvas.height)
      gl.uniform1f(uniforms.clock, clock)
      gl.uniform1f(uniforms.progress, progress)
      gl.uniform1i(uniforms.effect, focus[2])
      gl.drawArrays(gl.TRIANGLES, 0, 3)
      root!.classList.add('lit')
    }
    else {
      const radius = Math.min(width, height) * 0.39
      const x = radius - (offsetX + lens.x * width) * 1.6
      const y = radius - (offsetY + lens.y * height) * 1.6
      hand!.style.backgroundPosition = `${x}px ${y}px`
    }
  }

  function tick(now: number): void {
    const dt = Math.min((now - (last || now)) / 1000, 0.05)
    last = now
    clock += dt
    progress = Math.min(1, progress + dt / 0.72)
    const target = aim ?? {
      x: 0.49 + 0.17 * Math.sin(clock * 0.47 - 0.63),
      y: 0.5 + 0.075 * Math.sin(clock * 0.68),
    }
    const ease = 1 - Math.exp(-dt * (grab ? 24 : 6))
    lens.x += (target.x - lens.x) * ease
    lens.y += (target.y - lens.y) * ease
    draw()
    frame = requestAnimationFrame(tick)
  }

  async function load(): Promise<void> {
    const page = document.documentElement
    const look = page.dataset.look || 'default'
    const mode = page.classList.contains('light') ? 'light' : 'dark'
    const url = `${root!.dataset.shots}${look}-${mode}-1416.webp`
    if (request === url)
      return
    request = url
    const image = new Image()
    image.src = url
    try {
      await image.decode()
    }
    catch {
      if (request === url)
        request = ''
      return
    }
    if (url !== request)
      return

    // Snapshot the current blend, including an interrupted transition. The
    // draw happens here because WebGL can discard a presented back buffer.
    if (gl && source && width && height && !still.matches && sight.active) {
      draw()
      gl.activeTexture(gl.TEXTURE1)
      gl.copyTexImage2D(gl.TEXTURE_2D, 0, gl.RGB, 0, 0, canvas.width, canvas.height, 0)
      gl.activeTexture(gl.TEXTURE0)
      progress = 0
    }
    source?.remove()
    source = image
    image.alt = ''
    image.draggable = false
    focus = FOCUS[look] ?? FOCUS.default
    if (!initialized)
      init()
    if (gl) {
      gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, image)
      gl.generateMipmap(gl.TEXTURE_2D)
      gl.uniform1i(uniforms.lightMode, mode === 'light' ? 1 : 0)
      gl.uniform3fv(uniforms.look, rgb(getComputedStyle(root!).getPropertyValue('--look').trim()))
    }
    root!.classList.add('ready')
    resize()
    update()
  }

  function update(): void {
    const active = sight.active
    if (active)
      void load()
    if (active && source && !still.matches && gl) {
      if (!frame)
        frame = requestAnimationFrame(tick)
    }
    else {
      cancelAnimationFrame(frame)
      frame = last = 0
      progress = 1
      aim = null
      if (active)
        draw()
    }
  }

  // Only the lens claims touch drags. Swipes elsewhere scroll the page.
  const local = (event: PointerEvent): Pane => {
    const box = root.getBoundingClientRect()
    return { x: (event.clientX - box.left) / box.width, y: (event.clientY - box.top) / box.height }
  }

  hand.addEventListener('pointerdown', (event) => {
    const at = local(event)
    grab = { id: event.pointerId, dx: at.x - lens.x, dy: at.y - lens.y }
    hand.setPointerCapture(event.pointerId)
    aim = { ...lens }
  })

  root.addEventListener('pointermove', (event) => {
    if (grab ? event.pointerId !== grab.id : event.pointerType !== 'mouse' || still.matches)
      return
    const at = local(event)
    aim = {
      x: Math.max(0.12, Math.min(0.88, at.x - (grab?.dx ?? 0))),
      y: Math.max(0.2, Math.min(0.8, at.y - (grab?.dy ?? 0))),
    }
    if (still.matches || !gl) {
      Object.assign(lens, aim)
      draw()
    }
  })

  hand.addEventListener('lostpointercapture', () => {
    grab = null
    aim = null
  })
  root.addEventListener('pointerleave', () => {
    if (!grab)
      aim = null
  })
  new ResizeObserver(resize).observe(root)
  document.addEventListener('rox:appearance', update)
  still.addEventListener('change', update)
}
