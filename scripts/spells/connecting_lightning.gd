extends "res://scripts/spells/beam_spell.gd"

var affected_targets:Array[Node2D] = []

func cast():
	var new_ray:RayCast2D = create_ray_to_mouse(300)
	var targeted_body:Node2D = new_ray.get_collider()
	if targeted_body != null:
		if targeted_body is Enemy or targeted_body is Doodad:
			connect_lightning(targeted_body, global_position)
			for target in affected_targets:
				target.remove_from_group(&"AlreadyLightninged")
			affected_targets = []
		else:
			create_fading_line_to_point(to_local(new_ray.get_collision_point()), spell_stats.beam_texture, global_position, 0.1, 0.1)
	else:
		create_fading_line_to_point(new_ray.target_position, spell_stats.beam_texture, global_position, 0.1, 0.1)
	new_ray.queue_free()
	spend_mana(spell_stats.mana_cost)
	start_cooldown(spell_stats.cooldown)
		
func connect_lightning(target:PhysicsBody2D, connection_point:Vector2):
	const CONNECTION_RADIUS:int = 100
	target.add_to_group(&"AlreadyLightninged")
	affected_targets.append(target)
	target.take_damage(spell_stats.spell_damage, spell_stats.damage_type)
	create_fading_line_to_point((target.global_position - connection_point), spell_stats.beam_texture, connection_point, 0.2, 0.2)
	var new_shapecast = create_shapecast_to_point(Vector2(0, 0), 0, create_new_shape("circle", CONNECTION_RADIUS))
	new_shapecast.global_position = target.global_position
	new_shapecast.force_shapecast_update()
	var possible_connections = get_shapecast_colliders(new_shapecast)
	new_shapecast.queue_free()
	for body in possible_connections:
		if not body.is_in_group(&"AlreadyLightninged"):
			connect_lightning(body, target.global_position)
