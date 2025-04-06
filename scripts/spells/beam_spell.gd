extends "res://scripts/spells/base_spell.gd"


func create_ray_to_mouse(max_ray_length:int) -> RayCast2D:
	var new_ray:RayCast2D = RayCast2D.new()
	new_ray.target_position = get_local_mouse_position().limit_length(max_ray_length)
	new_ray.set_collision_mask_value(2, true)
	new_ray.set_collision_mask_value(1, false)
	add_child(new_ray)
	new_ray.force_raycast_update()
	return new_ray
	
func create_targetless_shapecast(shape) -> ShapeCast2D:
	var new_shapecast:ShapeCast2D = ShapeCast2D.new()
	new_shapecast.set_collision_mask_value(13, true)
	new_shapecast.set_collision_mask_value(1, false)
	new_shapecast.shape = shape
	return new_shapecast
	
	
func create_shapecast_to_mouse(max_length:int, shape:Shape2D):
	var new_shapecast:ShapeCast2D = create_shapecast_to_point(get_local_mouse_position(), max_length, shape)
	return new_shapecast

##point is local
func create_shapecast_to_point(point:Vector2, max_length:int, shape:Shape2D) -> ShapeCast2D:
	var new_shapecast:ShapeCast2D = create_targetless_shapecast(shape)
	new_shapecast.target_position = point.limit_length(max_length)
	add_child(new_shapecast)
	new_shapecast.force_shapecast_update()
	return new_shapecast
	
##point is local
func create_shapecast_rotated_to_point(point:Vector2, max_length:int, shape:Shape2D) -> ShapeCast2D:
	var new_shapecast:ShapeCast2D = create_shapecast_to_point(Vector2(point.length(), 0), max_length, shape)
	new_shapecast.global_rotation = position.angle_to_point(point)
	return new_shapecast
	
	
func create_temporary_line_to_point(target:Vector2, line_texture:Texture2D, start_point:Vector2, time:float):
	var temp_line:Line2D = create_line_to_point(target, line_texture, start_point)
	await get_tree().create_timer(time).timeout
	temp_line.queue_free()
	
func create_fading_line_to_point(target:Vector2, line_texture:Texture2D, start_point:Vector2, time_till_fade:float, time_to_fade:float):
	var temp_line:Line2D = create_line_to_point(target, line_texture, start_point)
	var fade_tween:Tween
	await get_tree().create_timer(time_till_fade).timeout
	fade_tween = create_tween()
	fade_tween.tween_property(temp_line, "self_modulate", Color(1, 1, 1, 0), time_to_fade)
	await  fade_tween.finished
	temp_line.queue_free()
	
	
func create_line_to_point(target:Vector2, line_texture:Texture2D, start_point:Vector2):
	var new_line:Line2D = Line2D.new()
	new_line = line_setup(new_line, line_texture)
	new_line.add_point(position)
	new_line.add_point(target)
	new_line.global_position = start_point
	get_visual_holder_node().add_child(new_line)
	return new_line
	
func line_setup(line:Line2D, line_texture:Texture2D):
	line.set_texture_mode(line.LineTextureMode.LINE_TEXTURE_TILE) #tile mode
	line.set_texture(line_texture)
	line.width = line_texture.get_height()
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
	

func get_shapecast_colliders(shapecast:ShapeCast2D, only_physicsbodies:bool=false) -> Array[Node]:
	var collider_array:Array[Node] = []
	for i in range(shapecast.get_collision_count()):
		if not only_physicsbodies:
			collider_array.append(shapecast.get_collider(i))
		else:
			if shapecast.get_collider(i) is PhysicsBody2D:
				collider_array.append(shapecast.get_collider(i))
	return collider_array
		
func get_all_raycast_colliders(raycast:RayCast2D, remove_exception:bool=true) -> Array[Node]:
	var collider_array:Array[Node] = []
	var current_collider:Node
	while raycast.is_colliding():
		current_collider = raycast.get_collider()
		if current_collider is Enemy or current_collider is Doodad:
			collider_array.append(current_collider)
		else:
			break
		raycast.add_exception(current_collider)
		raycast.force_raycast_update()
	if remove_exception:
		raycast.clear_exceptions()
	return collider_array
