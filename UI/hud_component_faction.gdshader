shader_type canvas_item;

uniform float strengh_param;

void vertex() {
  VERTEX.x += sin(TIME * 15.0) * strengh_param;
}

void fragment() {
	COLOR = texture(TEXTURE, UV);
	if (COLOR.a > 0.0) {
		float flip = clamp(sin(TIME * 3.0), 0.0, 0.2) * strengh_param;
		COLOR += vec4(flip, 0.0, 0.0, 1.0);
	}
}
