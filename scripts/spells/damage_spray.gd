extends "res://scripts/spells/spray_spell.gd"

func cast():
	var direction_to_mouse:Vector2 = global_position.direction_to(get_global_mouse_position())
	create_temporary_particle_emitter(spell_stats.particle_texture, \
	spell_stats.particle_emitter_settings, spell_stats.particle_process_material, \
	spell_stats.cooldown, true, Vector3(direction_to_mouse.x, direction_to_mouse.y, 0))
	start_cooldown(spell_stats.cooldown)
	var new_shapecast:ShapeCast2D = create_shapecast_rotated_to_point(get_local_mouse_position(), 100, create_new_shape("rectangle", Vector2(20, 100)))
	var bodies = get_shapecast_colliders(new_shapecast, true)
	for body:PhysicsBody2D in bodies:
		if body is Enemy or body is Doodad:
			body.take_damage(spell_stats.spray_damage, &"Fire")
	await get_tree().create_timer(1).timeout
	new_shapecast.queue_free()
