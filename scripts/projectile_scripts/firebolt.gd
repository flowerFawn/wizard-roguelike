extends "res://scripts/projectile_scripts/base_projectile.gd"


func _ready() -> void:
	connect_entered_signal_to_self()
	
	
func _physics_process(delta: float) -> void:
	move_speed_rotated(projectile_stats.speed, delta)

func on_body_entered(body):
	if is_hit_body_targeted(body):
		collision_impact(body)
