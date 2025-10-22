shader_type canvas_item;

uniform float fade_strength : hint_range(0.0, 2.0) = 1.0; // how strong fade is
uniform float radius : hint_range(0.0, 1.0) = 0.7;        // size of clear center
uniform vec4 bg_color : source_color = vec4(0.0, 0.0, 0.0, 0.0); // blend target color

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);

	// Compute distance from center (normalized to [0,1])
	vec2 centered = UV - vec2(0.5);
	float dist = length(centered) / radius;

	// Smooth fade
	float alpha = smoothstep(0.5 - fade_strength, 1.0, dist);

	// Mix image color with background color near edges
	COLOR = mix(tex_color, bg_color, alpha);
}
