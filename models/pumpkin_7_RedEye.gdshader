shader_type spatial;

const float radius = 0.015;
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 coo = vec2(UV.x, UV.y);
	float t = TIME;
	t = t - floor(t);

	vec2 iris = vec2(0.7, 0.55);
	float offset = t;
	vec3 clr = vec3(
		clamp(1.0 * coo.x + offset, 0.0, 1.0), 
		clamp(1.0 *coo.y + offset, 0.0, 1.0)
		, 1.0
		);
	clr = vec3(0.0, 0.0, 0.0);
	if (distance(iris, UV) < radius) {
		clr = vec3(1.0, 0.0, 0.0);
	}
	ALBEDO = clr * 5.0;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
