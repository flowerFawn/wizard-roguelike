extends Node2D
var is_on_cooldown = false

func try_cast():
	if not is_on_cooldown:
		cast()


func get_projectile_holder_node():
	return get_tree().get_current_scene().get_node("Projectiles")

##cooldown time is in seconds
func start_cooldown(cooldown_time):
	is_on_cooldown = true
	await get_tree().create_timer(cooldown_time).timeout
	is_on_cooldown = false
	
func cast():
	pass
