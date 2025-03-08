extends Doodad

var texture = preload("res://assets/projectile_sprites/effects/explosive_barrel_explosion_placeholder.png")

func prepare_to_destroy_self():
	const EXPLOSION_RADIUS = 50
	const EXPLOSION_DAMAGE = 60
	const IMPACT_VECTOR = Vector2(100, 0)
	var bodies_in_radius = get_enemies_in_radius(EXPLOSION_RADIUS)
	being_destroyed = true
	visible = false
	collision_layer = 0
	for body in bodies_in_radius:
		body.take_damage(EXPLOSION_DAMAGE, &"Fire")
		if body.has_method("knock"):
			body.knock(IMPACT_VECTOR.rotated(global_position.angle_to_point(body.global_position)))
	await create_fading_explosion_effect(texture, 0.2, 0.1)
	destroy_self()
	
	
	
func get_enemies_in_radius(radius:int, include_enemies_behind_terrain:bool=false) -> Array[Node]:
	var enemies_in_radius:Array[Node] = []
	var targeted_bodies:Array[Node] = []
	targeted_bodies.append_array(get_tree().get_nodes_in_group(&"Doodad"))
	targeted_bodies.append_array(get_tree().get_nodes_in_group(&"Enemy"))
	targeted_bodies.append(get_tree().get_nodes_in_group(&"Wizard")[0])
	for body in targeted_bodies:
		#finds enemies that would have overlapping hitboxes with the explosion radius
		#use this instead of creating a collision shape because it's more efficient
		#and also mainly because I couldn't find a way to update an area2d to get overlapping bodies on the same frame
		#uses the length of the vector between the two points compared to the total of the two radiuses added together to see if they overlap
		if Vector2(body.global_position - global_position).length_squared() < ((radius + body.get_hitbox_radius()) ** 2):
			if include_enemies_behind_terrain:
				enemies_in_radius.append(body)
			else:
				if not is_enemy_behind_terrain(body):
					enemies_in_radius.append(body)
	return enemies_in_radius
	
func is_enemy_behind_terrain(enemy) -> bool:
	var is_enemy_behind_terrain:bool = false
	var new_ray = create_ray_to_point(enemy.global_position - global_position)
	new_ray.set_collision_mask_value(1, false)
	new_ray.set_collision_mask_value(8, true)
	new_ray.force_raycast_update()
	is_enemy_behind_terrain = new_ray.is_colliding()
	#new_ray.queue_free()
	return is_enemy_behind_terrain
	
func create_ray_to_point(point:Vector2):
	var new_ray:RayCast2D = RayCast2D.new()
	new_ray.target_position = point
	add_child(new_ray)
	new_ray.set_global_rotation_degrees(0)
	return new_ray
	
	
func create_fading_explosion_effect(effect:Texture2D, time_till_fade:float, time_to_fade:float):
	var fading_effect = create_explosion_effect(effect)
	var fade_tween:Tween
	await get_tree().create_timer(time_till_fade).timeout
	fade_tween = create_tween()
	fade_tween.tween_property(fading_effect, "self_modulate", Color(1, 1, 1, 0), time_to_fade)
	await fade_tween.finished
	fading_effect.queue_free()
	
func create_explosion_effect(effect:Texture2D):
	var effect_sprite:Sprite2D = Sprite2D.new()
	effect_sprite.texture = effect
	effect_sprite.global_position = global_position
	get_visuals_holder_node().add_child(effect_sprite)
	return effect_sprite
