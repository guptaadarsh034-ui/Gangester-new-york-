shader_type spatial;
render_mode cull_back;

uniform sampler2D displacement_map : repeat_enable, filter_linear;
uniform float displacement_strength : hint_range(0.0, 1.0) = 0.22;
uniform float displacement_scale : hint_range(0.1, 20.0) = 5.0;
uniform vec4 terrain_color : source_color = vec4(0.20, 0.24, 0.22, 1.0);

void vertex() {
    vec2 uv = UV * displacement_scale;
    float height = texture(displacement_map, uv).r;
    VERTEX.y += (height - 0.5) * displacement_strength;
}

void fragment() {
    ALBEDO = terrain_color.rgb;
    ROUGHNESS = 0.92;
}
