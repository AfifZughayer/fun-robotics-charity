shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear, repeat_disable;
uniform float radius : hint_range(0.0, 40.0) = 12.0; // in pixels
uniform vec4 tint : source_color = vec4(0.0, 0.0, 0.0, 0.25);

const int SAMPLES = 48;
const float GOLDEN_ANGLE = 2.39996323;

void fragment() {
	vec3 col = vec3(0.0);
	float total = 0.0;

	for (int i = 0; i < SAMPLES; i++) {
		float t = sqrt((float(i) + 0.5) / float(SAMPLES));
		float a = float(i) * GOLDEN_ANGLE;
		vec2 offset = vec2(cos(a), sin(a)) * t * radius * SCREEN_PIXEL_SIZE;
		float weight = 1.0 - t * 0.7; // center counts more
		col += texture(screen_tex, SCREEN_UV + offset).rgb * weight;
		total += weight;
	}

	col /= total;
	COLOR = vec4(mix(col, tint.rgb, tint.a), 1.0);
}