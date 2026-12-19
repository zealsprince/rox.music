// Submit both shaders before checking the link, so the browser can compile
// them in parallel. Only read individual logs if the program failed.
export function program(gl: WebGL2RenderingContext, vertex: string, fragment: string): WebGLProgram | null {
  const linked = gl.createProgram()
  if (!linked)
    return null

  for (const type of [gl.VERTEX_SHADER, gl.FRAGMENT_SHADER]) {
    const shader = gl.createShader(type)
    if (!shader) {
      gl.deleteProgram(linked)
      return null
    }
    gl.shaderSource(shader, type === gl.VERTEX_SHADER ? vertex : fragment)
    gl.compileShader(shader)
    gl.attachShader(linked, shader)
    gl.deleteShader(shader)
  }

  gl.linkProgram(linked)
  if (!gl.getProgramParameter(linked, gl.LINK_STATUS)) {
    for (const shader of gl.getAttachedShaders(linked) ?? [])
      console.warn('WebGL:', gl.getShaderInfoLog(shader))
    console.warn('WebGL:', gl.getProgramInfoLog(linked))
    gl.deleteProgram(linked)
    return null
  }

  return linked
}
