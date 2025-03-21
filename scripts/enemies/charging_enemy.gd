extends Enemy

var charge_direction:float = 0

func additional_states(delta):
	match state:
		"charging":
			charging_state(delta)
			
func aware_actions():
	if is_wizard_in_los():
		start_charge()
		
func set_additional_states(new_state):
	match new_state:
		"charging":
			set_collision_mask_value(1, true)
			
func charging_state(delta):
	var charging_vector:Vector2 = Vector2(150, 0)
	var collision = move_and_collide(charging_vector.rotated(charge_direction) * delta)
	if collision != null:
		if collision.get_collider() is Wizard:
			collision.get_collider().take_damage(50, &"Physical")
		set_collision_mask_value(1, false)
		set_state("idle")
		make_stuck(2)
	
func start_charge():
	set_charge_direction()
	set_state("charging")
	
	
	
func set_charge_direction():
	charge_direction = global_position.angle_to_point(get_wizard_node().global_position)
	print(rad_to_deg(global_position.angle_to_point(get_wizard_node().global_position)))
