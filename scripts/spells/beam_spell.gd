extends "res://scripts/spells/base_spell.gd"


func create_ray_to_mouse(max_ray_length:int):
	var new_ray:RayCast2D = RayCast2D.new()
	new_ray.target_position = get_local_mouse_position().limit_length(max_ray_length)
	new_ray.set_collision_mask_value(2, 1)
	add_child(new_ray)
	new_ray.force_raycast_update()
	return new_ray
	
func create_shapecast_to_mouse(max_length:int, shape:Shape2D):
	var new_shapecast:ShapeCast2D = ShapeCast2D.new()
	new_shapecast.target_position = get_local_mouse_position().limit_length(max_length)
	new_shapecast.set_collision_mask_value(2, 1)
	new_shapecast.shape = shape
	add_child(new_shapecast)
	new_shapecast.force_shapecast_update()
	return new_shapecast
	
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
	
func create_new_shape(shape_type:String, size:Variant):
	var new_shape:Shape2D
	match shape_type:
		"rectangle":
			new_shape = RectangleShape2D.new()
			new_shape.size = size #Vector2
		"circle":
			new_shape = CircleShape2D.new()
			new_shape.radius = size #Int
	return new_shape
