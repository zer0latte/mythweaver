shader_type canvas_item;
render_mode unshaded;

uniform vec4 deep_green : source_color = vec4(0.012, 0.045, 0.032, 1.0);
uniform vec4 emerald_glow : source_color = vec4(0.08, 0.20, 0.14, 1.0);
uniform float fog_strength : hint_range(0.0, 0.25) = 0.055;
uniform float vignette_strength : hint_range(0.0, 1.0) = 0.38;
uniform float animation_speed : hint_range(0.0, 0.2) = 0.018;

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);

	float a = hash(i);
	float b = hash(i + vec2(1.0, 0.0));
	float c = hash(i + vec2(0.0, 1.0));
	float d = hash(i + vec2(1.0, 1.0));

	return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

void fragment() {
	vec2 uv = UV;
	float t = TIME * animation_speed;

	float broad_fog = noise(uv * 3.0 + vec2(t, -t * 0.55));
	float fine_fog = noise(uv * 7.0 - vec2(t * 0.7, t * 0.35));
	float fog = (broad_fog * 0.7 + fine_fog * 0.3) - 0.48;

	float center_light = 1.0 - smoothstep(0.08, 0.78, distance(uv, vec2(0.52, 0.48)));
	float vignette = smoothstep(0.28, 0.92, distance(uv, vec2(0.5, 0.5)));

	vec3 base = mix(deep_green.rgb, emerald_glow.rgb, center_light * 0.42);
	base += vec3(0.025, 0.055, 0.038) * max(fog, 0.0) * (fog_strength / 0.055);
	base *= 1.0 - vignette * vignette_strength;

	COLOR = vec4(base, 1.0);
}
