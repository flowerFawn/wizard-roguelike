shader_type canvas_item;


uniform float border_size = 1;


bool is_adjacent_to_colour(sampler2D t, vec2 v, vec2 p) {
	bool is_adjacent = false;
	p = p * border_size;
	// 0.1 should be equivilent to 1 pixel, but idk how to do that
	// try 1 / height, but idk how to get height
	if (texture(t, vec2(v.x, v.y + p.y)).a > 0.0)
	{
		is_adjacent = true;
	}
	else if (texture(t, vec2(v.x + p.x, v.y + p.y)).a > 0.0)
	{
		is_adjacent = true;
	}
	else if (texture(t, vec2(v.x + p.x, v.y)).a > 0.0)
	{
		is_adjacent = true;
	}
	else if (texture(t, vec2(v.x + p.x, v.y - p.y)).a > 0.0)
	{
		is_adjacent = true;
	}
	else if (texture(t, vec2(v.x, v.y - p.y)).a > 0.0)
	{
		is_adjacent = true;
	}
	else if (texture(t, vec2(v.x - p.x, v.y - p.y)).a > 0.0)
	{
		is_adjacent = true;
	}
	else if (texture(t, vec2(v.x - p.x, v.y)).a > 0.0)
	{
		is_adjacent = true;
	}
	else if (texture(t, vec2(v.x - p.x, v.y + p.y)).a > 0.0)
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
	//COLOR = vec4(0.1, 0.1, 0.0, 0.1);

	if(COLOR.a < 0.0001)
	{
		if (is_adjacent_to_colour(TEXTURE, UV, TEXTURE_PIXEL_SIZE))
		{
			COLOR = vec4(0.0, 0.0, 0.0, 1.0);
		}
	}

}




//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
