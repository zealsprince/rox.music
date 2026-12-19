// ── Glass over Diffuse ──

// The Shaders tab's figure. A canvas draws a piece of the Diffuse workspace
// (the cover over a wash of its own colours, the track info as bars, the seek
// line and transport), and one WebGL 2 fragment shader lays a pane of glass
// over part of it. The shader gets that picture as `screen` and returns
// pixels, the way a rox panel shader reads what sits under its rect.
//
// It renders only while the tab is showing and the frame is on screen. Under
// reduced motion it draws one frame and stops. Without WebGL 2 the still that
// the markup ships stays where it is.

const MAX_DPR = 2

// The pane's size as a share of the frame, and its corner as a share of its
// shorter side.
const PANE_W = 0.3
const PANE_H = 0.74
const PANE_R = 0.07

// Where the pane rests when it isn't moving: over the cover's right edge and
// the start of the track info.
const REST_X = 0.42
const REST_Y = 0.5

const VERTEX = `#version 300 es
void main() {
  vec2 corner = vec2(float((gl_VertexID << 1) & 2), float(gl_VertexID & 2));
  gl_Position = vec4(corner * 2.0 - 1.0, 0.0, 1.0);
}`

const FRAGMENT = `#version 300 es
precision highp float;

uniform sampler2D screen;
uniform vec2 resolution;
uniform vec2 center;
uniform vec2 half_size;
uniform float radius;
uniform float dpr;
uniform vec3 look;
uniform vec3 pointer;

out vec4 frag;

const float GOLDEN = 2.39996323;
const int TAPS = 12;

float box(vec2 p) {
  vec2 q = abs(p) - half_size + radius;
  return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - radius;
}

vec3 read(vec2 px, float lod) {
  return textureLod(screen, clamp(px / resolution, vec2(0.0), vec2(1.0)), lod).rgb;
}

// Interleaved gradient noise: cheap, even, and it never repeats visibly.
float grain(vec2 at) {
  return fract(52.9829189 * fract(dot(at, vec2(0.06711056, 0.00583715))));
}

void main() {
  // Device pixels with y down, the way the scene canvas was drawn.
  vec2 px = vec2(gl_FragCoord.x, resolution.y - gl_FragCoord.y);
  vec2 p = px - center;
  float d = box(p);
  vec3 base = read(px, 0.0);
  float dither = (grain(gl_FragCoord.xy) - 0.5) / 255.0;

  // The pane's shadow on the workspace, dropped a little and soft.
  float fall = box(p - vec2(0.0, 18.0 * dpr));
  float shade = 0.55 * (1.0 - smoothstep(-24.0 * dpr, 56.0 * dpr, fall));
  vec3 outside = base * (1.0 - shade);

  if (d > dpr) {
    frag = vec4(outside + dither, 1.0);
    return;
  }

  // The rim's outward normal, from the distance field itself.
  float e = 0.5 * dpr;
  vec2 n = normalize(vec2(box(p + vec2(e, 0.0)) - box(p - vec2(e, 0.0)),
                          box(p + vec2(0.0, e)) - box(p - vec2(0.0, e))) + 1e-6);

  // t runs from 0 where the bevel starts to 1 at the edge.
  float depth = max(-d, 0.0);
  float bevel = max(0.2 * min(half_size.x, half_size.y), 10.0 * dpr);
  float t = clamp(1.0 - depth / bevel, 0.0, 1.0);
  float bow = t * t;

  // The press, after Diffuse's own Glass: the stretch of rim near the hand
  // bows up to forty pixels deeper and frosts wider, falling off with the
  // gap to the pointer over about a third of the pane, and swelling in and
  // out with the hand's presence in pointer.z.
  float press = pointer.z * exp(-length(pointer.xy - px) / (0.35 * (half_size.x + half_size.y)));

  // Refraction. The face magnifies a little about its centre and the bevel
  // pulls the picture in from deeper inside the pane, harder toward the rim
  // as in Diffuse's Glass, so straight lines under it bend. Red, green and
  // blue bend by different amounts.
  vec2 lens = center + p * 0.88 - n * bow * (bevel * 0.85 + 40.0 * dpr * press);
  vec2 spread = -n * bow * 5.0 * dpr;

  // Frost: a jittered disc of taps on a blurrier mip level the wider it
  // reaches, so twelve taps come out smooth. It's nearly clear at the top
  // of the pane, thickens toward the bottom, and gets heavier into
  // the rim. The jitter is keyed to the pane, so the grain travels with it.
  vec2 u = p / half_size;
  float frost = mix(0.08, 1.0, smoothstep(-0.35, 0.75, u.y));
  float reach = dpr * (0.8 + 11.0 * frost + 8.0 * bow * (1.0 + 0.75 * press));
  float spin = 6.2831853 * grain(floor(p / dpr) + 17.0);
  float lod = log2(1.0 + reach * 0.3);
  vec3 color = vec3(0.0);
  for (int i = 0; i < TAPS; i++) {
    float k = float(i);
    float r = sqrt((k + 0.5) / float(TAPS)) * reach;
    float a = k * GOLDEN + spin;
    vec2 at = lens + vec2(cos(a), sin(a)) * r;
    color.r += read(at - spread, lod).r;
    color.g += read(at, lod).g;
    color.b += read(at + spread, lod).b;
  }
  color /= float(TAPS);

  // Frosted glass scatters a little light back, which lifts the blacks, and
  // it carries the faintest cast of the look's colour.
  color = mix(color, vec3(1.0), 0.015 + 0.06 * frost) + look * 0.015;
  color += (grain(p / dpr * 0.71) - 0.5) * 0.035 * frost;

  // Light from the upper left. The bevel facing it brightens, the far side
  // sinks a touch, and a thin line along the edge catches.
  vec2 light = normalize(vec2(-0.55, -0.85));
  float facing = dot(n, light);
  float lit = max(facing, 0.0);
  float away = max(-facing, 0.0);
  color += vec3(0.16) * pow(lit, 2.0) * smoothstep(0.35, 0.95, t);
  color *= 1.0 - 0.16 * away * smoothstep(0.55, 1.0, t);
  color += vec3(0.07) * pow(t, 5.0);

  float edge = 1.0 - smoothstep(0.0, 2.2 * dpr, depth);
  float inner = smoothstep(1.6 * dpr, 2.6 * dpr, depth) * (1.0 - smoothstep(2.6 * dpr, 4.0 * dpr, depth));
  vec3 catchlight = mix(vec3(1.0), look, 0.3);
  color += catchlight * edge * (0.18 + 0.8 * pow(lit, 3.0) + 0.3 * pow(away, 4.0));
  color += vec3(0.08) * inner * pow(lit, 2.0);

  // A broad reflection lying across the face, which slides as the pane
  // moves over the frame.
  float slide = (center.x / resolution.x - 0.5) * 1.6;
  float streak = dot(u, normalize(vec2(1.0, 0.55))) + slide;
  color += vec3(0.05) * exp(-pow((streak + 0.15) / 0.22, 2.0));
  color += vec3(0.03) * exp(-pow((streak - 0.42) / 0.07, 2.0));

  float inside = 1.0 - smoothstep(-0.5 * dpr, 0.5 * dpr, d);
  frag = vec4(mix(outside, color, inside) + dither, 1.0);
}`

interface Pane {
  x: number
  y: number
}

function compile(gl: WebGL2RenderingContext, type: number, source: string): WebGLShader | null {
  const shader = gl.createShader(type)
  if (!shader)
    return null

  gl.shaderSource(shader, source)
  gl.compileShader(shader)
  if (!gl.getShaderParameter(shader, gl.COMPILE_STATUS)) {
    console.warn('glass:', gl.getShaderInfoLog(shader))
    return null
  }

  return shader
}

function program(gl: WebGL2RenderingContext): WebGLProgram | null {
  const vertex = compile(gl, gl.VERTEX_SHADER, VERTEX)
  const fragment = compile(gl, gl.FRAGMENT_SHADER, FRAGMENT)
  const linked = gl.createProgram()
  if (!vertex || !fragment || !linked)
    return null

  gl.attachShader(linked, vertex)
  gl.attachShader(linked, fragment)
  gl.linkProgram(linked)
  if (!gl.getProgramParameter(linked, gl.LINK_STATUS)) {
    console.warn('glass:', gl.getProgramInfoLog(linked))
    return null
  }

  return linked
}

// Any CSS colour to 0..1 RGB, by letting a canvas parse it.
function rgb(css: string): [number, number, number] {
  const probe = document.createElement('canvas').getContext('2d')
  if (!probe)
    return [1, 1, 1]

  probe.fillStyle = css || '#fff'
  probe.fillRect(0, 0, 1, 1)
  const [r, g, b] = probe.getImageData(0, 0, 1, 1).data
  return [r / 255, g / 255, b / 255]
}

function rounded(ctx: CanvasRenderingContext2D, x: number, y: number, w: number, h: number, r: number): void {
  ctx.beginPath()
  ctx.roundRect(x, y, w, h, r)
}

// ── The workspace under the glass ──

// Diffuse at a glance: the playing cover with rounded corners on a dimmed
// wash of its own colours, and the playback card beside it. Text is drawn as
// bars, since the sleeves are invented art with no titles behind them.
function drawScene(ctx: CanvasRenderingContext2D, cover: HTMLImageElement, W: number, H: number): void {
  // The wash: the cover shrunk to a few pixels and blown back up, which is
  // a wide blur every browser draws the same.
  const small = document.createElement('canvas')
  small.width = 6
  small.height = 6
  const middle = document.createElement('canvas')
  middle.width = 48
  middle.height = 27
  small.getContext('2d')!.drawImage(cover, 0, 0, 6, 6)
  const mid = middle.getContext('2d')!
  mid.imageSmoothingQuality = 'high'
  mid.drawImage(small, -6, -10, 60, 47)

  ctx.imageSmoothingQuality = 'high'
  ctx.drawImage(middle, 0, 0, W, H)
  // Pulled down in saturation and brightness so the frame sits on the
  // black section without shouting.
  ctx.globalCompositeOperation = 'saturation'
  ctx.fillStyle = 'rgb(128 128 128 / 0.12)'
  ctx.fillRect(0, 0, W, H)
  ctx.globalCompositeOperation = 'source-over'
  ctx.fillStyle = 'rgb(10 10 14 / 0.42)'
  ctx.fillRect(0, 0, W, H)

  const vignette = ctx.createRadialGradient(W * 0.3, H * 0.45, H * 0.2, W * 0.5, H * 0.5, W * 0.75)
  vignette.addColorStop(0, 'rgb(0 0 0 / 0)')
  vignette.addColorStop(1, 'rgb(0 0 0 / 0.5)')
  ctx.fillStyle = vignette
  ctx.fillRect(0, 0, W, H)

  // The cover.
  const side = H * 0.64
  const cx = W * 0.075
  const cy = (H - side) / 2
  ctx.save()
  ctx.shadowColor = 'rgb(0 0 0 / 0.55)'
  ctx.shadowBlur = H * 0.07
  ctx.shadowOffsetY = H * 0.02
  rounded(ctx, cx, cy, side, side, side * 0.045)
  ctx.fillStyle = '#000'
  ctx.fill()
  ctx.restore()

  ctx.save()
  rounded(ctx, cx, cy, side, side, side * 0.045)
  ctx.clip()
  ctx.drawImage(cover, cx, cy, side, side)
  ctx.restore()

  // The playback card: title, artist and album, a heart, the seek line with
  // its times, then transport and volume.
  const left = W * 0.5
  const right = W * 0.93
  const bar = (x: number, y: number, w: number, h: number, fill: string): void => {
    rounded(ctx, x, y, w, h, h * 0.3)
    ctx.fillStyle = fill
    ctx.fill()
  }

  bar(left, H * 0.355, W * 0.18, H * 0.044, '#ffffff')
  bar(left, H * 0.43, W * 0.105, H * 0.024, 'rgb(216 216 212 / 0.85)')
  bar(left, H * 0.474, W * 0.085, H * 0.024, 'rgb(216 216 212 / 0.6)')

  // Heart outline at the title's far end.
  const hs = H * 0.04
  const hx = right - hs
  const hy = H * 0.36
  ctx.beginPath()
  ctx.moveTo(hx + hs / 2, hy + hs * 0.95)
  ctx.bezierCurveTo(hx - hs * 0.2, hy + hs * 0.45, hx + hs * 0.05, hy - hs * 0.15, hx + hs / 2, hy + hs * 0.22)
  ctx.bezierCurveTo(hx + hs * 0.95, hy - hs * 0.15, hx + hs * 1.2, hy + hs * 0.45, hx + hs / 2, hy + hs * 0.95)
  ctx.lineWidth = H * 0.0045
  ctx.strokeStyle = '#ffffff'
  ctx.stroke()

  // Seek.
  const seekY = H * 0.575
  const thick = H * 0.0055
  const played = 0.42
  bar(left, seekY, right - left, thick, 'rgb(255 255 255 / 0.22)')
  bar(left, seekY, (right - left) * played, thick, '#f2f2ee')
  ctx.beginPath()
  ctx.arc(left + (right - left) * played, seekY + thick / 2, H * 0.011, 0, Math.PI * 2)
  ctx.fillStyle = '#ee8fb0'
  ctx.fill()

  bar(left + W * 0.004, H * 0.615, W * 0.026, H * 0.02, 'rgb(216 216 212 / 0.7)')
  bar(right - W * 0.03, H * 0.615, W * 0.026, H * 0.02, 'rgb(216 216 212 / 0.7)')

  // Transport: previous, pause in its disc, next.
  const k = H * 0.022
  const ty = H * 0.705
  ctx.fillStyle = '#ffffff'
  const tx = left + k * 0.4

  ctx.fillRect(tx, ty - k * 0.55, k * 0.16, k * 1.1)
  ctx.beginPath()
  ctx.moveTo(tx + k * 0.95, ty - k * 0.55)
  ctx.lineTo(tx + k * 0.95, ty + k * 0.55)
  ctx.lineTo(tx + k * 0.18, ty)
  ctx.fill()

  const disc = tx + k * 2.6
  ctx.beginPath()
  ctx.arc(disc, ty, k * 1.05, 0, Math.PI * 2)
  ctx.fill()
  ctx.fillStyle = '#17181a'
  ctx.fillRect(disc - k * 0.36, ty - k * 0.4, k * 0.22, k * 0.8)
  ctx.fillRect(disc + k * 0.14, ty - k * 0.4, k * 0.22, k * 0.8)

  ctx.fillStyle = '#ffffff'
  const nx = disc + k * 1.7
  ctx.beginPath()
  ctx.moveTo(nx, ty - k * 0.55)
  ctx.lineTo(nx, ty + k * 0.55)
  ctx.lineTo(nx + k * 0.77, ty)
  ctx.fill()
  ctx.fillRect(nx + k * 0.79, ty - k * 0.55, k * 0.16, k * 1.1)

  // Volume, a short line with its knob.
  const vl = right - W * 0.085
  bar(vl, ty - thick / 2, W * 0.085, thick, 'rgb(255 255 255 / 0.22)')
  bar(vl, ty - thick / 2, W * 0.05, thick, '#f2f2ee')
  ctx.beginPath()
  ctx.arc(vl + W * 0.05, ty, H * 0.01, 0, Math.PI * 2)
  ctx.fillStyle = '#ee8fb0'
  ctx.fill()
}

// ── Wiring ──

export function wireGlass(): void {
  const root = document.querySelector<HTMLElement>('[data-glass]')
  const hand = root?.querySelector<HTMLElement>('[data-glass-hand]')
  const tab = root?.closest<HTMLElement>('.tab-pane')
  if (!root || !hand || !tab || !root.dataset.cover)
    return

  const coverUrl = root.dataset.cover
  const still = matchMedia('(prefers-reduced-motion: reduce)')

  let shown = tab.classList.contains('current')
  let inView = false
  let started = false
  let dead = false

  let canvas: HTMLCanvasElement | null = null
  let gl: WebGL2RenderingContext | null = null
  let scene: HTMLCanvasElement | null = null
  let cover: HTMLImageElement | null = null
  const uniforms: Record<string, WebGLUniformLocation | null> = {}

  let W = 0
  let H = 0
  let dpr = 1
  let frame = 0
  let last = 0
  let clock = 0

  // The pane's centre as a share of the frame, the spot it's heading for,
  // and how much the pointer counts against the drift.
  const pane: Pane = { x: REST_X, y: REST_Y }
  const aim: Pane = { x: REST_X, y: REST_Y }
  let held = 0
  // Where the hand is, as a share of the frame.
  const touch: Pane = { x: REST_X, y: REST_Y }
  let hold = 0
  let grab: { id: number, dx: number, dy: number } | null = null

  const drift = (time: number): Pane => ({
    x: 0.47 + 0.17 * Math.sin(time * 0.17 - 0.3) + 0.03 * Math.sin(time * 0.41),
    y: 0.5 + 0.07 * Math.sin(time * 0.23 + 1.1),
  })

  function readLook(): void {
    if (!gl)
      return

    const [r, g, b] = rgb(getComputedStyle(root!).getPropertyValue('--look').trim())
    gl.uniform3f(uniforms.look, r, g, b)
  }

  function resize(): boolean {
    if (!canvas || !gl || !scene || !cover)
      return false

    const box = root!.getBoundingClientRect()
    if (box.width < 2 || box.height < 2)
      return false

    dpr = Math.min(window.devicePixelRatio || 1, MAX_DPR)
    const w = Math.round(box.width * dpr)
    const h = Math.round(box.height * dpr)
    if (w === W && h === H)
      return true

    W = w
    H = h
    canvas.width = W
    canvas.height = H
    scene.width = W
    scene.height = H
    drawScene(scene.getContext('2d')!, cover, W, H)

    gl.viewport(0, 0, W, H)
    gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, gl.RGBA, gl.UNSIGNED_BYTE, scene)
    gl.generateMipmap(gl.TEXTURE_2D)
    gl.uniform2f(uniforms.resolution, W, H)
    gl.uniform1f(uniforms.dpr, dpr)
    return true
  }

  function draw(): void {
    if (!gl || W === 0)
      return

    const hw = W * PANE_W / 2
    const hh = H * PANE_H / 2
    gl.uniform2f(uniforms.center, pane.x * W, pane.y * H)
    gl.uniform3f(uniforms.pointer, touch.x * W, touch.y * H, held)
    gl.uniform2f(uniforms.half_size, hw, hh)
    gl.uniform1f(uniforms.radius, Math.min(hw, hh) * 2 * PANE_R)
    gl.drawArrays(gl.TRIANGLES, 0, 3)

    // The handle follows in CSS pixels.
    const cw = W / dpr
    const ch = H / dpr
    hand!.style.width = `${PANE_W * cw}px`
    hand!.style.height = `${PANE_H * ch}px`
    hand!.style.transform = `translate(${(pane.x - PANE_W / 2) * cw}px, ${(pane.y - PANE_H / 2) * ch}px)`

    if (!canvas!.classList.contains('lit')) {
      canvas!.classList.add('lit')
      root!.classList.add('running')
    }
  }

  function tick(now: number): void {
    frame = 0
    const dt = Math.min((now - (last || now)) / 1000, 0.05)
    last = now
    clock += dt

    // The pointer's pull eases in and out, so the pane never snaps between
    // the drift and the hand.
    held += (hold - held) * (1 - Math.exp(-dt * 3))
    const wander = drift(clock)
    const tx = wander.x + (aim.x - wander.x) * held
    const ty = wander.y + (aim.y - wander.y) * held
    const ease = 1 - Math.exp(-dt * (grab ? 18 : 4.5))
    pane.x += (tx - pane.x) * ease
    pane.y += (ty - pane.y) * ease

    draw()
    schedule()
  }

  const running = (): boolean => started && !dead && shown && inView && !document.hidden

  function schedule(): void {
    if (frame || !running())
      return

    if (still.matches) {
      pane.x = REST_X
      pane.y = REST_Y
      draw()
      return
    }

    frame = requestAnimationFrame(tick)
  }

  function halt(): void {
    if (frame)
      cancelAnimationFrame(frame)
    frame = 0
    last = 0
  }

  function update(): void {
    if (running())
      schedule()
    else
      halt()
  }

  function fail(): void {
    dead = true
    halt()
    canvas?.remove()
    root!.classList.remove('running')
  }

  async function start(): Promise<void> {
    started = true

    canvas = document.createElement('canvas')
    canvas.setAttribute('aria-hidden', 'true')
    gl = canvas.getContext('webgl2', { alpha: false, antialias: false, depth: false, stencil: false, powerPreference: 'low-power' })
    const linked = gl && program(gl)
    if (!gl || !linked) {
      dead = true
      return
    }

    cover = new Image()
    cover.src = coverUrl
    try {
      await cover.decode()
    }
    catch {
      dead = true
      return
    }

    gl.useProgram(linked)
    for (const name of ['screen', 'resolution', 'center', 'half_size', 'radius', 'dpr', 'look', 'pointer'])
      uniforms[name] = gl.getUniformLocation(linked, name)

    const texture = gl.createTexture()
    gl.activeTexture(gl.TEXTURE0)
    gl.bindTexture(gl.TEXTURE_2D, texture)
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.LINEAR_MIPMAP_LINEAR)
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.LINEAR)
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE)
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE)
    gl.uniform1i(uniforms.screen, 0)

    scene = document.createElement('canvas')
    root!.insertBefore(canvas, hand!)
    canvas.addEventListener('webglcontextlost', fail)

    readLook()
    resize()
    update()
  }

  function wake(): void {
    if (!started && shown && inView) {
      start()
      return
    }

    update()
  }

  // ── Pointer ──

  // A mouse steers the pane by hovering. Touch and pen drag it by the
  // handle, which leaves the rest of the frame to scroll the page.
  const local = (event: PointerEvent): Pane => {
    const box = root.getBoundingClientRect()
    return { x: (event.clientX - box.left) / box.width, y: (event.clientY - box.top) / box.height }
  }

  const keep = (at: Pane): void => {
    aim.x = Math.min(Math.max(at.x, PANE_W * 0.2), 1 - PANE_W * 0.2)
    aim.y = Math.min(Math.max(at.y, PANE_H * 0.35), 1 - PANE_H * 0.35)
  }

  root.addEventListener('pointermove', (event) => {
    const at = local(event)
    touch.x = at.x
    touch.y = at.y

    if (grab && event.pointerId === grab.id) {
      keep({ x: at.x - grab.dx, y: at.y - grab.dy })
      return
    }

    if (event.pointerType === 'mouse') {
      keep(at)
      hold = 1
    }
  })

  root.addEventListener('pointerleave', (event) => {
    if (event.pointerType === 'mouse' && !grab)
      hold = 0
  })

  hand.addEventListener('pointerdown', (event) => {
    if (event.pointerType === 'mouse')
      return

    const at = local(event)
    touch.x = at.x
    touch.y = at.y
    grab = { id: event.pointerId, dx: at.x - pane.x, dy: at.y - pane.y }
    hand.setPointerCapture(event.pointerId)
    keep({ x: pane.x, y: pane.y })
    hold = 1
  })

  const release = (event: PointerEvent): void => {
    if (!grab || event.pointerId !== grab.id)
      return

    grab = null
    hold = 0
  }
  hand.addEventListener('pointerup', release)
  hand.addEventListener('pointercancel', release)

  // ── When to draw ──

  tab.addEventListener('rox:tab', (event) => {
    shown = (event as CustomEvent<{ on: boolean }>).detail.on
    wake()
  })

  new IntersectionObserver((entries) => {
    inView = entries.some(entry => entry.isIntersecting)
    wake()
  }, { rootMargin: '120px 0px' }).observe(root)

  new ResizeObserver(() => {
    if (started && !dead && resize() && !frame && running())
      draw()
  }).observe(root)

  document.addEventListener('visibilitychange', update)
  document.addEventListener('rox:appearance', () => {
    readLook()
    if (running() && !frame)
      draw()
  })
  still.addEventListener('change', update)
}
