shader_type spatial;
render_mode cull_disabled, specular_disabled;

group_uniforms Color;
uniform sampler2D albedo_texture : source_color, hint_default_white, filter_linear_mipmap_anisotropic;
uniform vec3 shadow_color : source_color = vec3(0.4, 0.4, 0.68);

group_uniforms Shadow;
uniform float band_position : hint_range(-1.0, 1.0, 0.01) = 0.0;
uniform float band_softness : hint_range(0.001, 0.5, 0.001) = 0.02;
uniform float cast_softness : hint_range(0.001, 0.5, 0.001) = 0.1;
uniform float shadow_offset : hint_range(0.0, 0.1, 0.001) = 0.005;

// the blink moves this one
uniform vec2 uv_offset = vec2(0.0);

varying mat3 corner_planes;
varying vec3 corner_distances;

void vertex() {
	vec4 pos = MODELVIEW_MATRIX * vec4(VERTEX, 1.0);
	vec3 n = normalize(MODELVIEW_NORMAL_MATRIX * NORMAL);
	corner_planes = outerProduct(n, n);
	corner_distances = corner_planes * pos.xyz;
	
	UV += uv_offset;
}

vec3 get_round_offset(vec3 position, vec3 normal) {
	vec3 b = corner_distances - (corner_planes * position);
	float z = dot(b, normal);
	//z = 0.0;
	
	return normal * clamp(z, 0.0, 0.2);
}

void fragment() {
	// flat triangles leave teeth on the shadow
	LIGHT_VERTEX = VERTEX + get_round_offset(VERTEX, NORMAL);
	LIGHT_VERTEX += NORMAL * shadow_offset;
	
	vec3 color = texture(albedo_texture, UV).rgb;
	//float edge = 1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0);
	//color += edge * edge * 0.3;
	
	ALBEDO = color;
	ROUGHNESS = 1.0;
}

void light() {
	float value = dot(NORMAL, LIGHT) - band_position;
	value = smoothstep(-band_softness, band_softness, value);
	//value = step(0.5, value);
	
	float mask = ATTENUATION;
	vec3 color = vec3(0.0);
	if (LIGHT_IS_DIRECTIONAL) {
		mask = smoothstep(0.5 - cast_softness, 0.5 + cast_softness, ATTENUATION);
		color = shadow_color;
	}
	
	color = mix(color, vec3(1.0), value * mask);
	//color = vec3(mask);
	DIFFUSE_LIGHT += color * LIGHT_COLOR / PI;
}
