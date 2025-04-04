extends Enemy

var on_charge_cooldown:bool = false
var charge_direction:float = 0

func additional_states(delta):
	match state:
		"charging":
			charging_state(delta)
			
func aware_actions():
	if is_wizard_in_los() and not on_charge_cooldown:
		start_charge()
		
func set_additional_states(new_state):
	match new_state:
		"charging":
			set_collision_mask_value(1, true)
			
func leave_knocked():
	set_state(previous_state)
	if state == "charging":
		end_charge()
	velocity = Vector2(0, 0)
	set_collision_mask_value(2, false)
			
func start_charge_cooldown(time:float):
	on_charge_cooldown = true
	await get_tree().create_timer(time).timeout
	on_charge_cooldown = false

func charging_state(delta):
	var charging_vector:Vector2 = Vector2(enemy_stats.charge_speed, 0)
	var collision = move_and_collide(charging_vector.rotated(charge_direction) * delta)
	if collision != null:
		if collision.get_collider() is Wizard:
			collision.get_collider().take_damage(enemy_stats.charge_damage, LoadedResources.DAMAGE_TYPES_DICT[&"Physical"])
		end_charge()
	
func start_charge(delayed:bool = true):
	look_towards_wizard()
	set_charge_direction()
	if delayed:
		set_state("charging")
		make_stuck(enemy_stats.chargeup_time)
	else:
		set_state("charging")
		
func end_charge():
	set_collision_mask_value(1, false)
	set_state("idle")
	make_stuck(enemy_stats.charge_stun_time)
	start_charge_cooldown(enemy_stats.charge_cooldown + enemy_stats.charge_stun_time)
	
	
	
func set_charge_direction():
	charge_direction = global_position.angle_to_point(get_wizard_node().global_position)
