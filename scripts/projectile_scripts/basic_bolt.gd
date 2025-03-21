extends "res://scripts/projectile_scripts/base_projectile.gd"
var f:int = 0
func _ready() -> void:
	setup()
	$Collision.shape.radius = projectile_stats.hitbox_radius
	$BoltSprite.texture = projectile_stats.texture
	connect_entered_signal_to_self()
	
	
func _physics_process(delta: float) -> void:
	var speed_with_acceleration = speed_with_acceleration(current_speed_sans_acceleration, projectile_stats.speed_gain, delta)
	move_speed_rotated(speed_with_acceleration, delta)
	destroy_if_reached_decay_distance()
