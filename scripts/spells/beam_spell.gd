extends "res://scripts/spells/base_spell.gd"


func create_ray_to_mouse(max_ray_length:int):
	var new_ray:RayCast2D = RayCast2D.new()
	new_ray.target_position = get_local_mouse_position().limit_length(max_ray_length)
	new_ray.set_collision_mask_value(2, 1)
	add_child(new_ray)
	new_ray.force_raycast_update()
	return new_ray
	
	
func create_line_to_point(target:Vector2, line_texture:Texture2D):
	var new_line:Line2D = Line2D.new()
	new_line = line_setup(new_line, line_texture)
	new_line.add_point(position)
	new_line.add_point(target)
	add_child(new_line)
	return new_line
	
func line_setup(line:Line2D, line_texture:Texture2D):
	line.set_texture_mode(1) #tile mode
	line.set_texture(line_texture)
	return line
