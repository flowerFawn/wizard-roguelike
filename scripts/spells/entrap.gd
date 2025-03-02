extends "res://scripts/spells/base_spell.gd"

var line_texture = preload("res://assets/projectile_sprites/lines/psychic_ray.png")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func cast():
	var new_ray:RayCast2D = create_ray_to_mouse()
	var new_line:Line2D = create_line_from_ray(new_ray.target_position)
	var targeted_body = new_ray.get_collider()
	if targeted_body is Enemy:
		targeted_body.make_stuck(5)
	new_ray.queue_free()
	start_cooldown(spell_stats.cooldown)
	await get_tree().create_timer(0.3).timeout
	new_line.queue_free()
	

func create_ray_to_mouse():
	const MAX_RAY_LENGTH = 200
	
	var new_ray:RayCast2D = RayCast2D.new()
	
	new_ray.target_position = get_local_mouse_position().limit_length(MAX_RAY_LENGTH)
	new_ray.set_collision_mask_value(2, 1)
	add_child(new_ray)
	new_ray.force_raycast_update()
	return new_ray
	
func create_line_from_ray(ray_target):
	var new_line:Line2D = Line2D.new()
	new_line = line_setup(new_line)
	new_line.add_point(position)
	new_line.add_point(ray_target)
	add_child(new_line)
	return new_line

func line_setup(line:Line2D):
	line.set_texture_mode(1) #tile mode
	line.set_texture(line_texture)
	return line
