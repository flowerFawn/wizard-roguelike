extends "res://scripts/projectile_scripts/base_projectile.gd"
const SPEED = 300


func _physics_process(delta: float) -> void:
	move_speed_rotated(SPEED, delta)
