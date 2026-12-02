shader_type spatial;
render_mode blend_add, depth_draw_opaque, cull_disabled, unshaded;

uniform sampler2D noise_tex : repeat_enable, filter_linear_mipmap;
uniform vec4 energy_color : source_color = vec4(0.2, 0.85, 1.0, 1.0);
uniform float emission_strength : hint_range(0.0, 10.0, 0.1) = 3.0;
uniform float shimmer_speed : hint_range(0.0, 5.0, 0.05) = 0.8;
uniform float noise_scale : hint_range(0.1, 10.0, 0.1) = 2.0;
uniform float fresnel_power : hint_range(0.5, 8.0, 0.1) = 3.0;
uniform float fresnel_intensity : hint_range(0.0, 5.0, 0.1) = 1.5;

void fragment() {
	vec2 scroll_uv = UV * noise_scale + vec2(TIME * shimmer_speed * 0.4, -TIME * shimmer_speed);
	float noise_val = texture(noise_tex, scroll_uv).r;

	float ndotv = clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0);
	float fresnel = pow(1.0 - ndotv, fresnel_power) * fresnel_intensity;

	float shimmer = smoothstep(0.25, 0.85, noise_val) + fresnel;
	vec3 final_col = energy_color.rgb * shimmer;

	ALBEDO = final_col;
	EMISSION = final_col * emission_strength;
	ALPHA = clamp(shimmer, 0.0, 1.0);
}