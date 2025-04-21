extends "res://scripts/spells/beam_spell.gd"


##Deprecated, used beams before sprays were implemented. please don't use this :(
func cast():
	var new_ray:RayCast2D = create_ray_to_mouse(100)
	#create_temporary_line_to_point(new_ray.target_position, texture, 0.8)
	create_fading_line_to_point(new_ray.target_position, spell_stats.beam_texture, global_position, 0.5, 0.3)
	var targeted_body = new_ray.get_collider()
	if targeted_body is Enemy:
		targeted_body.apply_condition(spell_stats.applied_condition, spell_stats.timed_condition, spell_stats.condition_time)
	new_ray.queue_free()
	start_cooldown(spell_stats.cooldown)
	spend_mana(spell_stats.mana_cost)
