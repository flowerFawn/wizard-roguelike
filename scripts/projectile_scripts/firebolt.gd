extends "res://scripts/projectile_scripts/base_projectile.gd"


func _physics_process(delta: float) -> void:
	move_speed_rotated(projectile_stats.speed, delta)

func _ready() -> void:
	pass
