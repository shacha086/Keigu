shader_type canvas_item;

uniform float scale = 1.0;
uniform vec4 color : source_color = vec4(1.0, 0.0, 0.0, 1.0);
uniform float softness = 0.5; // 控制渐变柔和度（0=硬边，1=柔边）

void vertex() {
	VERTEX *= scale;  // 缩放
}

void fragment() {
	// Called for every pixel the material is visible on.
	vec2 centered = UV - vec2(0.5);
	float dist = max(abs(centered.x), abs(centered.y)) / 0.5;
	float alpha = smoothstep(softness, 1.0, dist); // 平滑边缘
	COLOR = vec4(color.rgb, (1.0 - alpha) * color.a);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
