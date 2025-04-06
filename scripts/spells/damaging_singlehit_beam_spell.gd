extends "res://scripts/spells/beam_spell.gd"

func cast():
	var new_ray:RayCast2D = create_ray_to_mouse(300)
	var targeted_body:Node2D = new_ray.get_collider()
	new_ray.queue_free()
	if targeted_body != null:
		if targeted_body is Enemy or targeted_body is Doodad:
			targeted_body.take_damage(spell_stats.spell_damage, spell_stats.damage_type)
		create_fading_line_to_point(to_local(new_ray.get_collision_point()), spell_stats.beam_texture, global_position, 0.1, 0.1)
	else:
		create_fading_line_to_point(new_ray.target_position, spell_stats.beam_texture, global_position, 0.1, 0.1)
	start_cooldown(spell_stats.cooldown)
	spend_mana(spell_stats.mana_cost)
