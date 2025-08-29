// comment
const MAX_COUNT = 3;

const VERTEX_SOURCE = `#version 300 es
in vec2 in_position;
uniform mat3 transform;
void main() {
  gl_Position = vec4((transform * vec3(in_position, 1.0)).xy, 0.0, 1.0);
}`;

const FRAGMENT_SOURCE = `#version 300 es
precision highp float;
uniform vec4 tint;
out vec4 out_color;
void main() { out_color = tint; }`;

function compile_shader(gl, type, source) {
  const shader = gl.createShader(type);
  gl.shaderSource(shader, source);
  gl.compileShader(shader);
  if (!gl.getShaderParameter(shader, gl.COMPILE_STATUS)) {
    throw new Error(gl.getShaderInfoLog(shader) ?? "compile failed");
  }
  return shader;
}

function main() {
  const canvas = document.querySelector("#canvas");
  const gl = canvas.getContext("webgl2", { antialias: true, alpha: false });
  const program = gl.createProgram();
  const positions = new Float32Array([-0.5, -0.5, 0.5, -0.5, 0.0, 0.5]);

  gl.attachShader(program, compile_shader(gl, gl.VERTEX_SHADER, VERTEX_SOURCE));
  gl.attachShader(program, compile_shader(gl, gl.FRAGMENT_SHADER, FRAGMENT_SOURCE));
  gl.linkProgram(program);
  gl.useProgram(program);

  const vao = gl.createVertexArray();
  const buffer = gl.createBuffer();
  gl.bindVertexArray(vao);
  gl.bindBuffer(gl.ARRAY_BUFFER, buffer);
  gl.bufferData(gl.ARRAY_BUFFER, positions, gl.STATIC_DRAW);

  const location = gl.getAttribLocation(program, "in_position");
  gl.enableVertexAttribArray(location);
  gl.vertexAttribPointer(location, 2, gl.FLOAT, false, 0, 0);
  gl.uniform4f(gl.getUniformLocation(program, "tint"), 1, 0.5, 0, 1);

  gl.viewport(0, 0, canvas.width, canvas.height);
  gl.clearColor(0.1, 0.1, 0.1, 1.0);
  gl.enable(gl.DEPTH_TEST);

  function frame(time) {
    gl.clear(gl.COLOR_BUFFER_BIT | gl.DEPTH_BUFFER_BIT);
    gl.drawArrays(gl.TRIANGLES, 0, MAX_COUNT);
    requestAnimationFrame(frame);
  }
  requestAnimationFrame(frame);
}

main();
