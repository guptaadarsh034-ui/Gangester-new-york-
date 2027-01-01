shader_type canvas_item;
uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;
uniform float strength : hint_range(0.0, 0.01) = 0.0;

void fragment() {
	vec2 direction = normalize(SCREEN_UV - vec2(0.5));
	vec2 offset = direction * strength;
	vec4 center = texture(screen_texture, SCREEN_UV);
	vec4 near_sample = texture(screen_texture, SCREEN_UV - offset);
	vec4 far_sample = texture(screen_texture, SCREEN_UV - offset * 2.0);
	COLOR = center * 0.58 + near_sample * 0.27 + far_sample * 0.15;
}
