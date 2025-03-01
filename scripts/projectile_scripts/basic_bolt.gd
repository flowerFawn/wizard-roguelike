extends "res://scripts/projectile_scripts/base_projectile.gd"


func _ready() -> void:
	setup()
	$Collision.shape.radius = projectile_stats.hitbox_radius
	$BoltSprite.texture = projectile_stats.texture
	connect_entered_signal_to_self()
	
	
func _physics_process(delta: float) -> void:
	move_speed_rotated(projectile_stats.speed, delta)
