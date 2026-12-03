shader_type spatial;



void fragment() {
	// Called for every pixel the material is visible on.
	ALPHA = 0.5;
	ALBEDO = vec3(197.0,128,97) / 255.0;
	EMISSION = vec3(0,0,0);
}
