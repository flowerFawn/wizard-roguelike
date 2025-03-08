extends "res://scripts/projectile_scripts/base_projectile.gd"
var f:int = 0
func _ready() -> void:
	setup()
	$Collision.shape.radius = projectile_stats.hitbox_radius
	$BoltSprite.texture = projectile_stats.texture
	connect_entered_signal_to_self()
	
	
func _physics_process(delta: float) -> void:
	move_speed_rotated(current_speed, delta)
	destroy_if_reached_decay_distance()
	current_speed = gain_speed_exponential(current_speed, projectile_stats.speed_gain, delta)
