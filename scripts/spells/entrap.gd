extends "res://scripts/spells/beam_spell.gd"

var line_texture = preload("res://assets/projectile_sprites/lines/psychic_ray.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func cast():
	var new_ray:RayCast2D = create_ray_to_mouse(200)
	var targeted_body = new_ray.get_collider()
	if targeted_body != null:
		var new_line:Line2D = create_line_to_point(targeted_body.global_position - global_position, line_texture)
		
		if targeted_body is Enemy:
			targeted_body.make_stuck(5)
		new_ray.queue_free()
		start_cooldown(spell_stats.cooldown)
		await get_tree().create_timer(0.3).timeout
		new_line.queue_free()
	else:
		new_ray.queue_free()
	
