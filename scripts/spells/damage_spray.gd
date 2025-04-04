extends "res://scripts/spells/spray_spell.gd"

func cast():
	var direction_to_mouse:Vector2 = global_position.direction_to(get_global_mouse_position())
	create_temporary_particle_emitter(spell_stats.particle_texture, \
	spell_stats.particle_emitter_settings, spell_stats.particle_process_material, \
	spell_stats.cooldown, true, Vector3(direction_to_mouse.x, direction_to_mouse.y, 0))
	var new_shapecast:ShapeCast2D = create_shapecast_rotated_to_point(get_local_mouse_position(), 1, create_new_shape("rectangle", spell_stats.spray_area))
	new_shapecast.position = Vector2(spell_stats.spray_area.x / 2, 0).rotated(new_shapecast.rotation)
	var bodies = get_shapecast_colliders(new_shapecast, true)
	for body:PhysicsBody2D in bodies:
		if body is Enemy or body is Doodad:
			body.take_damage(spell_stats.spell_damage, spell_stats.damage_type)
		if body is Enemy and spell_stats.applies_condition:
			body.apply_condition(spell_stats.applied_condition, spell_stats.timed_condition, spell_stats.condition_time)
	new_shapecast.queue_free()
	start_cooldown(spell_stats.cooldown)
	spend_mana(spell_stats.mana_cost)
