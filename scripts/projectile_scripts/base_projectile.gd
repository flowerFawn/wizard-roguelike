extends Area2D
@export var projectile_stats:ProjectileStats
var current_speed:float
var remaining_pierce:int
var distance_traveled:int = 0
var r = RandomNumberGenerator.new()

func move_speed_rotated(speed:float, delta:float):
	position += Vector2(speed, 0).rotated(global_rotation) * delta
	distance_traveled += (Vector2(speed, 0).rotated(global_rotation) * delta).length()

func connect_entered_signal_to_self():
	connect(&"body_entered", on_body_entered)
	

func on_body_entered(body):
	if is_hit_body_targeted(body):
		collision_impact(body)
		deal_damage(body, projectile_stats.damage, projectile_stats.damage_type)
		on_hit_effect(body)
		if body.is_in_group("Environment"):
			destroy_self()
		elif remaining_pierce != -1:
			remaining_pierce -= 1
			if remaining_pierce < 0:
				destroy_self()
		
func on_hit_effect(body):
	pass

func is_hit_body_targeted(hit_body):
	var body_is_targeted:bool = false
	for targeted_group in projectile_stats.targeted_groups:
		if hit_body.is_in_group(targeted_group):
			body_is_targeted = true
			break
	return body_is_targeted
		
		
func collision_impact(body):
	if body is Enemy and projectile_stats.impact > 1:
		body.knock(Vector2(projectile_stats.impact, 0).rotated(rotation))
		
		
func deal_damage(body, damage, damage_type):
	if body.has_method("take_damage"):
		body.take_damage(damage, damage_type)

func destroy_self():
	self.queue_free()

func setup():
	r.randomize()
	add_inaccuracy()
	current_speed = projectile_stats.speed
	remaining_pierce = projectile_stats.pierce
	
	
func destroy_if_reached_decay_distance():
	if projectile_stats.decay_distance != 0 and distance_traveled > projectile_stats.decay_distance:
		destroy_self()
		
	
	
func add_inaccuracy():
	#adds a number between nevative half the inaccuracy and positive half the inaccuracy
	rotation_degrees += r.randi_range(-projectile_stats.inaccuracy / 2, projectile_stats.inaccuracy / 2)
	
func gain_speed_exponential(speed:int, gain:float, delta:float):
	return speed + speed * gain * delta
