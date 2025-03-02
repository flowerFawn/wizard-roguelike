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
	#workaround for the amount it would increase being so small that it was lost in floating points
	#counts 10 frames then does the speed increase, so the increase isn't so small it gets lost
	if f == 10:
		current_speed = gain_speed_exponential(current_speed, projectile_stats.speed_gain * 10, delta)
		f = 0
	else:
		f += 1
