extends "res://scripts/spells/beam_spell.gd"

func cast():
	var new_ray:RayCast2D = create_ray_to_mouse(100)
	var targeted_body = new_ray.get_collider()
	if targeted_body is Enemy:
		targeted_body.apply_condition(&"Burning", true, 5)
	new_ray.queue_free()
