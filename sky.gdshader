shader_type sky;

uniform sampler2D panorama : source_color, filter_linear_mipmap;
uniform float vertical_offset : hint_range(-0.5, 0.5) = 0.1;

void sky() {
	// SKY_COORDS.y goes from 0.0 (top/zenith) to 1.0 (bottom/nadir)
	vec2 uv = SKY_COORDS;
	uv.y = clamp(uv.y + vertical_offset, 0.001, 0.999);
	COLOR = texture(panorama, uv).rgb;
}