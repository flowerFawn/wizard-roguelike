extends Projectile

func on_body_entered(body):
	const IMPACT_VECTOR:Vector2 = Vector2(150, 0)
	if body is Enemy or body is Doodad:
		body.knock(IMPACT_VECTOR.rotated(deg_to_rad(r.randi_range(0, 360))), false, false)
		
func on_area_entered(body):
	const NEW_TARGETED_GROUPS:Array[String] = ["Enemy", "Wizard", "Environment", "Doodad"]
	if body is Projectile:
		body.global_position = global_position
		body.redirect(deg_to_rad(r.randi_range(0, 360)), 3, NEW_TARGETED_GROUPS)
	
func _ready() -> void:
	const RANGE_FROM_SPAWN:int = 150
	var goal_positon = get_local_mouse_position().limit_length(RANGE_FROM_SPAWN)
	setup()
	goal_positon = to_global(goal_positon)
	decelerate_to_point(goal_positon, 2)
	rotation = 0

func setup():
	start_decay_timer()
	projectile_stats = projectile_stats.duplicate()
	connect_entered_signal_to_self()
	connect("area_entered", on_area_entered)
	

func aim_projectile():
	pass
	
func redirect(new_rotation_radians:float, speed_multiplier:float, new_targeted_groups:Array[String]):
	pass
