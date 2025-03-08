extends "res://scripts/spells/beam_spell.gd"

var texture = preload("res://assets/projectile_sprites/lines/wind_gust.png")
func cast():
	const IMPACT_VECTOR = Vector2(100, 0)
	var new_targeted_groups:Array[String] = ["Enemy", "Environment", "Doodad"]
	var shapecast:ShapeCast2D = create_shapecast_to_mouse(40, create_new_shape("circle", 15))
	shapecast.set_collide_with_areas(true)
	shapecast.set_collision_mask_value(9, true)
	shapecast.force_shapecast_update()
	var bodies = get_shapecast_colliders(shapecast)
	for body in bodies:
		if body is Enemy or body is Doodad:
			body.knock(IMPACT_VECTOR.rotated(global_position.angle_to_point(body.global_position)), false)
		if body is Projectile:
			body.global_rotation = shapecast.target_position.angle()
			body.current_speed *= 2
			body.projectile_stats.decay_distance *= 2
			body.projectile_stats.targeted_groups = new_targeted_groups
	create_fading_line_to_point(shapecast.target_position, texture, 0.5, 0.3)
	shapecast.queue_free()
	start_cooldown(spell_stats.cooldown)
