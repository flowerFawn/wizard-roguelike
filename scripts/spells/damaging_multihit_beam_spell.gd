extends "res://scripts/spells/beam_spell.gd"

func cast():
	var new_ray:RayCast2D = create_ray_to_mouse(300)
	var targeted_bodies:Array[Node] = get_all_raycast_colliders(new_ray)
	new_ray.queue_free()
	for body in targeted_bodies:
		if body is Enemy or body is Doodad:
			body.take_damage(spell_stats.beam_damage, &"Holy")
	create_fading_line_to_point(new_ray.target_position, spell_stats.beam_texture,0.1, 0.1)
	start_cooldown(spell_stats.cooldown)
	spend_mana(spell_stats.mana_cost)
