extends Area2D
class_name Projectile

@export var projectile_stats:ProjectileStats
var current_speed_sans_acceleration:float
var time_existed:float
var remaining_pierce:int
var distance_traveled:float = 0
var being_destroyed:bool = false
var r = RandomNumberGenerator.new()



	
#region GETTERS

func get_visuals_holder_node():
	return get_tree().get_nodes_in_group(&"Visual Holder")[0]
	
func get_enemies_in_radius(radius:int, include_enemies_behind_terrain:bool=false) -> Array[Node]:
	var enemies_in_radius:Array[Node] = []
	var targeted_bodies:Array[Node] = []
	targeted_bodies.append_array(get_tree().get_nodes_in_group(&"Doodad"))
	targeted_bodies.append_array(get_tree().get_nodes_in_group(&"Enemy"))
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
	var enemy_behind_terrain:bool = false
	var new_ray = create_ray_to_point(enemy.global_position - global_position)
	new_ray.set_collision_mask_value(1, false)
	new_ray.set_collision_mask_value(8, true)
	new_ray.force_raycast_update()
	enemy_behind_terrain = new_ray.is_colliding()
	#new_ray.queue_free()
	return enemy_behind_terrain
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


func create_temporary_effect_at_projectile(effect:Texture2D, time:float):
	var temporary_effect = create_effect_at_projectile(effect)
	await get_tree().create_timer(time).timeout
	temporary_effect.queue_free()
		
		
func create_effect_at_projectile(effect:Texture2D):
	var effect_sprite:Sprite2D = Sprite2D.new()
	effect_sprite.texture = effect
	effect_sprite.global_position = global_position
	get_visuals_holder_node().add_child(effect_sprite)
	return effect_sprite

#endregion

#region COLLISION DETECTION

func is_hit_body_targeted(hit_body):
	var body_is_targeted:bool = false
	for targeted_group in projectile_stats.targeted_groups:
		if hit_body.is_in_group(targeted_group):
			body_is_targeted = true
			break
	return body_is_targeted
		
		
func create_ray_to_point(point:Vector2):
	var new_ray:RayCast2D = RayCast2D.new()
	new_ray.target_position = point
	add_child(new_ray)
	new_ray.set_global_rotation_degrees(0)
	return new_ray

#endregion

#region EFFECTS

func on_hit_effect(_body):
	pass

func on_body_entered(body):
	if is_hit_body_targeted(body):
		collision_impact(body)
		deal_damage(body, projectile_stats.damage, projectile_stats.damage_type)
		on_hit_effect(body)
		if body.is_in_group("Environment"):
			prepare_to_destroy_self(true)
		elif remaining_pierce != -1:
			remaining_pierce -= 1
			if remaining_pierce < 0:
				prepare_to_destroy_self(true)

func collision_impact(body):
	if (body is Enemy or body is Doodad) and projectile_stats.impact > 1:
		body.knock(Vector2(projectile_stats.impact, 0).rotated(rotation))
		
		
func deal_damage(body:Node2D, damage:float, damage_type:DamageType):
	if body.has_method("take_damage"):
		if projectile_stats.change_damage_based_on_speed:
			body.take_damage(damage * (speed_with_acceleration(current_speed_sans_acceleration, projectile_stats.speed_gain, 0)/ projectile_stats.speed), damage_type)
		else:
			body.take_damage(damage, damage_type)
#endregion

#region PER FRAME


func destroy_if_reached_decay_distance():
	if not being_destroyed:
		if projectile_stats.decay_distance != 0 and distance_traveled > projectile_stats.decay_distance:
			prepare_to_destroy_self()
			

	


#endregion

#region SETUP

func setup():
	start_decay_timer()
	projectile_stats = projectile_stats.duplicate()
	add_inaccuracy()
	current_speed_sans_acceleration = projectile_stats.speed
	remaining_pierce = projectile_stats.pierce
	
func start_decay_timer():
	if projectile_stats.decay_time != 0:
		await get_tree().create_timer(projectile_stats.decay_time).timeout
		if not being_destroyed:
			destroy_self()
	
func add_inaccuracy():
	#adds a number between nevative half the inaccuracy and positive half the inaccuracy
	@warning_ignore("integer_division")
	rotation_degrees += r.randi_range(-projectile_stats.inaccuracy / 2, projectile_stats.inaccuracy / 2)

func connect_entered_signal_to_self():
	connect(&"body_entered", on_body_entered)
	
#endregion

#region DESTROYING SELF

func destroy_self():
	self.queue_free()
	
func prepare_to_destroy_self(_from_hit:bool=false):
	being_destroyed = true
	destroy_self()
	
#endregion

#region CALLED BY OTHERS

func redirect(new_rotation_radians:float, speed_multiplier:float, new_targeted_groups:Array[String]):
	global_rotation = new_rotation_radians
	current_speed_sans_acceleration *= speed_multiplier
	projectile_stats.decay_distance *= speed_multiplier
	projectile_stats.targeted_groups = new_targeted_groups

#endregion

#region MOVEMENT

func speed_with_acceleration(speed_without_acceleration:float, gain:float, delta:float):
	time_existed += delta
	return speed_without_acceleration * ((1 + gain) ** time_existed)

func move_speed_rotated(speed:float, delta:float):
	position += Vector2(speed, 0).rotated(global_rotation) * delta
	distance_traveled += (Vector2(speed, 0).rotated(global_rotation) * delta).length()

func decelerate_to_point(goal_point:Vector2, time:float):
	##Uses a global position!!
	var movement_tween:Tween = create_tween()
	movement_tween.set_ease(Tween.EASE_OUT)
	movement_tween.set_trans(Tween.TRANS_CIRC)
	movement_tween.tween_property(self, "global_position", goal_point, time)


#endregion
