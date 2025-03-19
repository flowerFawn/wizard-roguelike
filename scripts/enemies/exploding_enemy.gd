extends Enemy

var exploding_sprite = preload("res://assets/enemy_sprites/exploding_exploder.png")
var explosion_sprite = preload("res://assets/projectile_sprites/effects/exploder_goblin_explosion.png")

func aware_actions():
	const DISTANCE_TO_EXPLODE:int = 80
	if get_wizard_node().global_position.distance_to(global_position) < DISTANCE_TO_EXPLODE:
		if not being_destroyed:
			prepare_to_destroy_self()

func prepare_to_destroy_self():
	if not being_destroyed:
		being_destroyed = true
		await explode_self()
		destroy_self()


#region EXPLODING

func explode_self():
	const EXPLOSION_RADIUS:int = 48
	const EXPLOSION_DAMAGE:int = 60
	const TIME_TILL_EXPLODE:float = 1.5
	set_state("stuck")
	$Sprite.texture = exploding_sprite
	await get_tree().create_timer(TIME_TILL_EXPLODE).timeout
	for body in get_bodies_in_radius(48):
		if not body == self:
			body.take_damage(EXPLOSION_DAMAGE, &"Fire")
	visible = false
	$CollisionShape2D.disabled = true
	await create_fading_effect_at_projectile(explosion_sprite, 1, 1)


func get_bodies_in_radius(radius:int, include_bodies_behind_terrain:bool=false) -> Array[Node]:
	var bodies_in_radius:Array[Node] = []
	var targeted_bodies:Array[Node] = []
	targeted_bodies.append_array(get_tree().get_nodes_in_group(&"Doodad"))
	targeted_bodies.append_array(get_tree().get_nodes_in_group(&"Enemy"))
	targeted_bodies.append(get_wizard_node())
	for body in targeted_bodies:
		#finds bodies that would have overlapping hitboxes with the explosion radius
		#use this instead of creating a collision shape because it's more efficient
		#and also mainly because I couldn't find a way to update an area2d to get overlapping bodies on the same frame
		#uses the length of the vector between the two points compared to the total of the two radiuses added together to see if they overlap
		if Vector2(body.global_position - global_position).length_squared() < ((radius + body.get_hitbox_radius()) ** 2):
			if include_bodies_behind_terrain:
				bodies_in_radius.append(body)
			else:
				if not is_enemy_behind_terrain(body):
					bodies_in_radius.append(body)
	return bodies_in_radius
	
func is_enemy_behind_terrain(enemy) -> bool:
	var enemy_behind_terrain:bool = false
	var new_ray = create_ray_to_point(enemy.global_position - global_position)
	new_ray.set_collision_mask_value(1, false)
	new_ray.set_collision_mask_value(8, true)
	new_ray.force_raycast_update()
	enemy_behind_terrain = new_ray.is_colliding()
	new_ray.queue_free()
	return enemy_behind_terrain
	
func create_ray_to_point(point:Vector2):
	var new_ray:RayCast2D = RayCast2D.new()
	new_ray.target_position = point
	add_child(new_ray)
	new_ray.set_global_rotation_degrees(0)
	return new_ray

#endregion

#region VISUALS

func create_fading_effect_at_projectile(effect:Texture2D, time_till_fade:float, time_to_fade:float):
	var fading_effect = create_effect_at_projectile(effect)
	var fade_tween:Tween
	await get_tree().create_timer(time_till_fade).timeout
	fade_tween = create_tween()
	fade_tween.tween_property(fading_effect, "self_modulate", Color(1, 1, 1, 0), time_to_fade)
	await fade_tween.finished
	fading_effect.queue_free()
	
func create_effect_at_projectile(effect:Texture2D):
	var effect_sprite:Sprite2D = Sprite2D.new()
	effect_sprite.texture = effect
	effect_sprite.global_position = global_position
	get_visuals_holder_node().add_child(effect_sprite)
	return effect_sprite
	
#endregion
