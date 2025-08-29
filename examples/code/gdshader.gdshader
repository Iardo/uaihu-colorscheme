// comment
/* block comment */
shader_type canvas_item;
render_mode blend_mix, unshaded;

#define MAX_COUNT 10

const float PI_HALF = 1.5708;
const int STEPS = 4;

uniform vec4 tint_color : source_color = vec4(1.0, 0.5, 0.0, 1.0);
uniform float speed : hint_range(0.0, 10.0, 0.1) = 1.0;
uniform sampler2D noise_texture : repeat_enable, filter_nearest;
uniform bool enabled = true;

varying vec2 world_position;

struct Wave {
    float amplitude;
    float frequency;
};

float square(float value) {
    return value * value;
}

void vertex() {
    world_position = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
    VERTEX.y += sin(TIME * speed + VERTEX.x) * 2.0;
}

void fragment() {
    vec4 base = texture(TEXTURE, UV);
    vec4 noise = texture(noise_texture, UV * 2.0 + vec2(TIME * 0.1));
    float strength = 0.0;

    for (int i = 0; i < STEPS; i++) {
        strength += square(noise.r) / float(STEPS);
    }

    if (enabled && strength > 0.5) {
        COLOR = mix(base, tint_color, strength);
    } else if (base.a < 0.01) {
        discard;
    } else {
        COLOR = base * 0xFF;
    }
    COLOR.rgb *= step(0.2, UV.x) * 3.14e-1;
}
