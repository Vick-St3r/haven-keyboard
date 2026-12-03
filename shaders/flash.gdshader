shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;
uniform sampler2D gradient : source_color, repeat_enable;
uniform vec2 center = vec2(0.5, 0.5);
uniform float radius = 0.5;
uniform float softness = 2.0;
uniform float strength = 1.0;
uniform float rotation = 0.0;

void fragment() {
	vec4 screen = texture(screen_texture, SCREEN_UV);
	vec2 dir = UV - vec2(0.5);
	float angle = atan(dir.y, dir.x);
	float normalized_angle = (angle + PI + rotation) / (2.0 * PI);
	float gradient_uv = fract(normalized_angle);
	float dist = distance(UV, vec2(0.5, 0.5));
	float mask = smoothstep(radius, radius + softness, dist) * strength;
	COLOR = screen + texture(gradient, vec2(gradient_uv, 0.5))*mask + mask/2.0;
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
