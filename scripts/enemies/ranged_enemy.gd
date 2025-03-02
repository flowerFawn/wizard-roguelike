extends Enemy

func get_new_target_position():
	const GOAL_DISTANCE_FROM_WIZARD = 200
	return last_known_wizard_position - Vector2(GOAL_DISTANCE_FROM_WIZARD, 0).rotated(\
	global_position.angle_to_point(last_known_wizard_position))
