// comment
/* block comment /* nested */ */
enable f16;

const PI: f32 = 3.14159265;
const MAX_LIGHTS = 4u;
override scale: f32 = 2.0;

struct Camera {
    view_projection: mat4x4<f32>,
    eye: vec3<f32>,
    time: f32,
}

struct VertexOutput {
    @builtin(position) position: vec4<f32>,
    @location(0) uv: vec2<f32>,
}

alias Color = vec4<f32>;

@group(0) @binding(0) var<uniform> camera: Camera;
@group(0) @binding(1) var albedo_texture: texture_2d<f32>;
@group(0) @binding(2) var linear_sampler: sampler;
@group(1) @binding(0) var<storage, read_write> output_buffer: array<vec4<f32>>;

var<private> counter: u32 = 0u;

fn square(value: f32) -> f32 {
    return value * value;
}

@vertex
fn vs_main(@location(0) position: vec3<f32>, @location(1) uv: vec2<f32>) -> VertexOutput {
    var output: VertexOutput;
    output.position = camera.view_projection * vec4<f32>(position, 1.0);
    output.uv = uv;
    return output;
}

@compute @workgroup_size(8, 8, 1)
fn cs_main(@builtin(global_invocation_id) id: vec3<u32>) {
    output_buffer[id.x] = vec4<f32>(f32(id.x), 0.0, 0.0, 1.0);
}

@fragment
fn fs_main(input: VertexOutput) -> @location(0) Color {
    let base = textureSample(albedo_texture, linear_sampler, input.uv);
    var total = vec3<f32>(0.0);
    let lit = true;

    for (var i = 0u; i < MAX_LIGHTS; i++) {
        if (lit && i != 2u) {
            total += base.rgb * square(sin(camera.time * PI));
        } else if (base.a < 0.01) {
            discard;
        }
    }

    switch counter {
        case 0u, 1u: { total *= scale; }
        default: { }
    }
    return Color(total, 0xFFu * 1e-2);
}
