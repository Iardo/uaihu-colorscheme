// comment
/* block comment */
#version 450 core
#define MAX_LIGHTS 4
#ifdef USE_FOG
#endif

precision highp float;

layout(location = 0) in vec3 in_position;
layout(location = 1) in vec2 in_uv;
layout(location = 0) out vec4 out_color;
layout(std140, binding = 0) uniform Camera {
    mat4 view_projection;
    vec3 eye;
};
layout(binding = 1) uniform sampler2D albedo_texture;

uniform float time;
uniform vec3 light_colors[MAX_LIGHTS];
const float PI = 3.14159265;

struct Material {
    vec3 color;
    float roughness;
};

float square(in float value) {
    return value * value;
}

vec3 shade(Material material, vec3 normal, vec3 light_dir) {
    float diffuse = max(dot(normalize(normal), light_dir), 0.0);
    return material.color * diffuse * (1.0 - material.roughness);
}

void main() {
    vec4 base = texture(albedo_texture, in_uv);
    vec3 total = vec3(0.0);
    Material material = Material(base.rgb, 0.5);
    bool lit = true;

    for (int i = 0; i < MAX_LIGHTS; i++) {
        if (lit && i != 2) {
            total += shade(material, in_position, light_colors[i]);
        } else if (base.a < 0.01) {
            discard;
        }
    }

    gl_Position = view_projection * vec4(in_position, 1.0);
    out_color = vec4(total * square(sin(time * PI)), 0xFF * 1e-2);
}
