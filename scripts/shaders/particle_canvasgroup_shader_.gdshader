shader_type canvas_item;
render_mode unshaded;

uniform float border_size = 1;
uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

bool is_adjacent_to_colour(sampler2D t, vec2 v, vec2 p) {
	bool is_adjacent = false;
	p = p * border_size;
	// 0.1 should be equivilent to 1 pixel, but idk how to do that
	// try 1 / height, but idk how to get height
	if (textureLod(t, vec2(v.x, v.y + p.y), 0.0).a > 0.0001)
	{
		is_adjacent = true;
	}
	else if (textureLod(t, vec2(v.x + p.x, v.y + p.y), 0.0).a > 0.0001)
	{
		is_adjacent = true;
	}
	else if (textureLod(t, vec2(v.x + p.x, v.y), 0.0).a > 0.0001)
	{
		is_adjacent = true;
	}
	else if (textureLod(t, vec2(v.x + p.x, v.y - p.y), 0.0).a > 0.0001)
	{
		is_adjacent = true;
	}
	else if (textureLod(t, vec2(v.x, v.y - p.y), 0.0).a > 0.0001)
	{
		is_adjacent = true;
	}
	else if (textureLod(t, vec2(v.x - p.x, v.y - p.y), 0.0).a > 0.0001)
	{
		is_adjacent = true;
	}
	else if (textureLod(t, vec2(v.x - p.x, v.y), 0.0).a > 0.0001)
	{
		is_adjacent = true;
	}
	else if (textureLod(t, vec2(v.x - p.x, v.y + p.y), 0.0).a > 0.0001)
	{
		is_adjacent = true;
	}
	return is_adjacent;
}


void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.

	vec4 c = textureLod(screen_texture, SCREEN_UV, 0.0);

	if (c.a > 0.0001) {
		c.rgb /= c.a;
	}

	COLOR *= c;



	if(COLOR.a < 0.0001)
	{
		// the (1.0/640) and (1.0/360) are for the rendered pixel size, hopefully this works idk
		if (is_adjacent_to_colour(screen_texture, SCREEN_UV, vec2((1.0/640.0), (1.0/360.0))))
		{
			COLOR = vec4(0.0, 0.0, 0.0, 1.0);
		}
	}

}




//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
