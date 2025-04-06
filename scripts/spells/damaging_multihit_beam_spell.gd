extends "res://scripts/spells/beam_spell.gd"

func cast():
	var new_ray:RayCast2D = create_ray_to_mouse(300)
	var targeted_bodies:Array[Node] = get_all_raycast_colliders(new_ray, false)

	for body in targeted_bodies:
		if body is Enemy or body is Doodad:
			body.take_damage(spell_stats.spell_damage, spell_stats.damage_type)
	#this will happen if something it was colliding with was not an enemy or doodad, and so didn't have its exception removed
	if new_ray.is_colliding():
		create_fading_line_to_point(to_local(new_ray.get_collision_point()), spell_stats.beam_texture, global_position, 0.1, 0.1)
	else:
		create_fading_line_to_point(new_ray.target_position, spell_stats.beam_texture, global_position, 0.1, 0.1)
	new_ray.queue_free()
	start_cooldown(spell_stats.cooldown)
	spend_mana(spell_stats.mana_cost)
