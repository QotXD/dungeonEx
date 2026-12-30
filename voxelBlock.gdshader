shader_type spatial;

uniform sampler2D albedo_texture : source_color, filter_nearest;
uniform vec4 tint_color : source_color = vec4(1.0);
uniform float tiles_per_unit = 1.0;
instance uniform vec3 color_tint = vec3(1.0); // Multiplier around 1.0 (e.g. 0.9 to 1.1)

varying vec3 local_pos;
varying vec3 local_normal;

void vertex() {
	local_pos = VERTEX;
	local_normal = NORMAL;
}

void fragment() {
	vec3 blend = abs(local_normal);
	vec2 uv;
	if (blend.x > blend.y && blend.x > blend.z) {
		uv = local_pos.zy * tiles_per_unit + 0.5;
	} else if (blend.y > blend.z) {
		uv = local_pos.xz * tiles_per_unit + 0.5;
	} else {
		uv = local_pos.xy * tiles_per_unit + 0.5;
	}

	vec4 tex = texture(albedo_texture, uv);
	ALBEDO = tex.rgb * tint_color.rgb * color_tint;
}
