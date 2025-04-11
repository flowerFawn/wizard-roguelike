extends AnimatableBody2D
class_name Enemy

var state:String = "idle"
var previous_state:String = "idle"
var velocity:Vector2 = Vector2(0, 0)
var r = RandomNumberGenerator.new()
var tome_scene:PackedScene = preload("res://scenes/doodads/tome.tscn")
var old_position:Vector2
var on_contact_damage_cooldown:bool = false
var last_known_wizard_position:Vector2
var current_tile_terrain:StringName
var being_destroyed:bool = false
var speed_this_frame:float
var current_conditions:Array[Condition]
var timers_paused:bool = false


@export var enemy_stats: EnemyStats


var current_hp:float

func _ready():
	setup()
	
	
func setup():
	r.randomize()
	set_state("idle")
	current_hp = enemy_stats.max_hp
	$PathfindingAgent.set_navigation_layer_value(1, false)
	$PathfindingAgent.set_navigation_layer_value(enemy_stats.navigation_layer, true)
	$Sprite.sprite_frames = enemy_stats.sprite_frames
	$Sprite.play(&"walk")
	$CollisionShape2D.shape.radius = enemy_stats.hitbox_radius
	$DamageBox/CollisionShape2D.shape.radius = enemy_stats.hitbox_radius
	#$TilemapDetection/CollisionShape2D.shape.radius = enemy_stats.hitbox_radius
	$TilemapDetection.connect(&"body_shape_entered", update_current_tile)
	
	

func _physics_process(delta: float) -> void:
	const ACTIVE_DISTANCE_FROM_PLAYER = 600
	if global_position.distance_squared_to(get_wizard_node().global_position) < ACTIVE_DISTANCE_FROM_PLAYER ** 2:
		set_condition_timers_paused(false)
		speed_this_frame = enemy_stats.speed
		run_current_conditions(delta)
		current_tile_effects(delta)
		run_state(delta)
	elif not timers_paused:
		set_condition_timers_paused(true)

#region STATE FUNCTION

func run_state(delta):
	match state:
		"idle":
			idle_state(delta)
		"knocked":
			knocked_state(delta)
		"aware":
			aware_state(delta)
		"stuck":
			pass
		_:
			additional_states(delta)

func additional_states(delta):
	pass
			
func idle_state(delta):
	aim_length_limited_raycast(get_wizard_node().global_position - global_position)
	if is_wizard_in_los():
		#that's where the wizard is
		become_aware_of_wizard($LineOfSight.get_collider().global_position)
	else:
		idle_wander()
		velocity = get_vector_to_move_towards_path_point()
		move_and_collide(velocity * delta * 0.5)


func aware_state(delta):
	deal_damage()
	aware_actions()
	look_towards_wizard()
	
	aim_length_limited_raycast(get_wizard_node().global_position - global_position)
	update_known_wizard_position()
	set_pathfinding_target_position(get_new_target_position())
	
	velocity = get_vector_to_move_towards_path_point()
	move_and_collide(velocity * delta)


func knocked_state(delta):
	const DECAY_AMOUNT:int = 50
	var collision:KinematicCollision2D
	velocity = decay_current_velocity(velocity, delta, DECAY_AMOUNT)
	#the move_and_collide in this if statement makes them move
	collision = move_and_collide(velocity * delta)
	#if it doesn't collide then move_and_collide returns null, so it stops if it hits something
	if velocity.length() < 10:
		leave_knocked()
	if  collision != null:
		if collision.get_collider() is Enemy:
			collision.get_collider().knock(velocity)
		leave_knocked()
		take_damage(velocity.length() / 2, LoadedResources.DAMAGE_TYPES_DICT[&"Physical"])
#endregion


#region PATHFINDING
func set_pathfinding_target_position(target:Vector2):
	$PathfindingAgent.set_target_position(target)
	
func get_next_path_point():
	return $PathfindingAgent.get_next_path_position()

func get_vector_to_path_point(speed):
	return Vector2(speed, 0).rotated(get_angle_to(get_next_path_point()))
	
func idle_wander():
	if $PathfindingAgent.is_navigation_finished() or old_position == position:
		set_pathfinding_target_position(global_position + \
		Vector2(randi_range(-enemy_stats.speed, enemy_stats.speed),\
		randi_range(-enemy_stats.speed, enemy_stats.speed)))
	#if they get stuck they go somewhere else.
	old_position = position
		
		
func get_vector_to_move_towards_path_point():
	velocity = get_vector_to_path_point(speed_this_frame)
	if $PathfindingAgent.is_target_reached():
		velocity = Vector2(0, 0)
	return velocity
	
func get_new_target_position():
	return last_known_wizard_position
	
func update_known_wizard_position():
	if is_wizard_in_los():
		last_known_wizard_position = $LineOfSight.get_collider().global_position
	else:
		if $PathfindingAgent.is_target_reached():
			set_state("idle")
	
	
func decay_current_velocity(start_velocity:Vector2, delta:float, decay_amount:int):
	return start_velocity - Vector2(decay_amount, 0).rotated(start_velocity.angle()) * delta

#endregion


#region DAMAGING AND ACTIONS

func deal_damage():
	const CONTACT_DAMAGE_COOLDOWN:float = 0.5
	if not on_contact_damage_cooldown:
		for body in $DamageBox.get_overlapping_bodies():
			if body.is_in_group(&"Wizard"):
				body.take_damage(enemy_stats.contact_damage, LoadedResources.DAMAGE_TYPES_DICT[&"Physical"])
				on_contact_damage_cooldown = true
				await get_tree().create_timer(CONTACT_DAMAGE_COOLDOWN).timeout
				on_contact_damage_cooldown = false

func aware_actions():
	pass

#endregion


#region DAMAGE AND DEATH
func take_damage(base_damage:float, damage_type:DamageType):
	var dealt_damage:float = 0
	damage_type.apply_damage_effects(self, base_damage)
	dealt_damage = damage_type.get_dealt_damage(self, base_damage)
	if dealt_damage > 0:
		current_hp -= dealt_damage
		if current_hp < 0:
			prepare_to_destroy_self()
		else:
			for _x in range(4):
				visible = false
				await get_tree().create_timer(0.05).timeout
				visible = true
				await get_tree().create_timer(0.05).timeout
	
func fall_to_pit():
	var fall_tweener:Tween = create_tween()
	set_state("stuck")
	fall_tweener.tween_property(self, "scale", Vector2(0, 0), 1)
	await  fall_tweener.finished
	prepare_to_destroy_self()
	
	
func prepare_to_destroy_self():
	destroy_self()
	
func destroy_self():
	state = "dying"
	var tome_drop_roll = r.randi_range(1, 100)
	if tome_drop_roll <= enemy_stats.tome_chance_on_death:
		create_tome()
	queue_free()
	
func create_tome():
	var tome_instance:Node = tome_scene.instantiate()
	tome_instance.global_position = global_position
	tome_instance.tome_settings = enemy_stats.dropped_tome_settings
	#gets the object holder node. should only be one
	get_tree().get_nodes_in_group(&"Object Holder")[0].call_deferred("add_child", tome_instance)

#endregion


#region PLAYER DETECTION
func aim_length_limited_raycast(target):
	$LineOfSight.target_position = target
	$LineOfSight.target_position = $LineOfSight.target_position.limit_length(250)
	
	
	
##line of sight
func is_wizard_in_los():
	if $LineOfSight.get_collider() != null:
		if $LineOfSight.get_collider().is_in_group("Wizard"):
			return true
		else:
			return false
	else:
		return false

#endregion


#region TILE DETECTION
func current_tile_effects(delta):
	##Standard terrain is &"Normal"
	match current_tile_terrain:
		&"Burns":
			if not has_exact_condition(LoadedResources.CONDITIONS_DICT["HeavyBurn"]):
				apply_condition(LoadedResources.CONDITIONS_DICT["HeavyBurn"], true, 1)
		&"Pit":
			fall_to_pit()
	
func update_current_tile(tile_rid:RID, tilemap:Node2D, _body_shape_index:int, _local_shape_index:int):
	var tile_coords:Vector2i = tilemap.get_coords_for_body_rid(tile_rid)
	var tile_data:TileData = tilemap.get_cell_tile_data(tile_coords)
	current_tile_terrain = tile_data.get_custom_data("Terrain")


#endregion



#region CONDITIONS
func apply_condition(condition:Condition, timed_condition:bool, time:float=0) -> void:
	current_conditions.append(condition)
	condition.on_apply(self)
	if timed_condition:
		#could use SceneTreeTimer but need to pause when out of acting distance
		var condition_timer:Timer = create_new_condition_timer(time, condition.unique_condition_name)
		await condition_timer.timeout
		condition_timer.queue_free()
		if has_exact_condition(condition):
			remove_condition(condition, true)

func create_new_condition_timer(time:float, condition_name:StringName) -> Timer:
	var condition_timer:Timer = Timer.new()
	add_child(condition_timer)
	condition_timer.add_to_group("Condition Timers")
	condition_timer.add_to_group(condition_name + " Timer")
	condition_timer.start(time)
	return condition_timer

		
func remove_condition(condition:Condition, timer_already_removed:bool=false) -> void:
	#removes oldest timer (if removing timer) and oldest version of that condition in the list
	#it just works ig
	if not timer_already_removed:
		for child in get_children():
			if child.is_in_group(condition.unique_condition_name + " Timer"):
				child.queue_free()
				break
	condition.on_remove(self)
	current_conditions.erase(condition)
	
func set_condition_timers_paused(paused:bool) -> void:
	get_tree().call_group("Condition Timers", "set_paused", paused)
	timers_paused = paused
	
func has_exact_condition(condition:Condition) -> bool:
	if condition in current_conditions:
		return true
	else:
		return false
		
func has_condition_with_tag(checked_tag:StringName) -> bool:
	for condition in current_conditions:
		if checked_tag in condition.tags:
			return true
	return false
	
func get_amount_of_conditions_with_tag(checked_tag:StringName) -> int:
	var total_conditions_with_tag:int = 0
	for condition in current_conditions:
		if checked_tag in condition.tags:
			total_conditions_with_tag += 1
	return total_conditions_with_tag
	
func remove_conditions_with_tag(tag:StringName, amount:int=-1):
	var remaining_conditions_to_remove:int = amount
	for condition in current_conditions:
		if tag in condition.tags:
			remove_condition(condition)
			if remaining_conditions_to_remove != -1:
				if remaining_conditions_to_remove == 0:
					break
				else:
					remaining_conditions_to_remove -1
	
#endregion


#region CONDITION EFFECTS
func run_current_conditions(delta:float):
	for condition in current_conditions:
		condition.run_condition(self, delta)



#endregion


#region GETTERS
func get_wizard_node() -> Wizard:
	#should only be one wizard, which this will return
	return get_tree().get_nodes_in_group(&"Wizard")[0]
	
func get_hp():
	return current_hp
	
func get_hp_rounded():
	return int(current_hp)
	
func get_hitbox_radius():
	return enemy_stats.hitbox_radius
	
func get_visuals_holder_node():
	return get_tree().get_nodes_in_group(&"Visual Holder")[0]
#endregion


#region STATE CHANGES
func become_aware_of_wizard(wizard_position:Vector2):
	set_pathfinding_target_position(wizard_position)
	set_state("aware")


func set_state(new_state:String):
	previous_state = state
	state = new_state
	match new_state:
		"idle":
			$PathfindingAgent.set_target_desired_distance(20)
		"aware":
			$PathfindingAgent.set_target_desired_distance(10)
		_:
			set_additional_states(new_state)
			
func set_additional_states(new_state):
	pass
			
func make_stuck(time_stuck):
	previous_state = state
	var pre_stuck_state:String = state
	set_state("stuck")
	velocity = Vector2(0, 0)
	await get_tree().create_timer(time_stuck).timeout
	if previous_state != "stuck":
		set_state(pre_stuck_state)
	else:
		set_state("idle")
			
func knock(impact:Vector2, from_projectile:bool=true, hit_enemies:bool=true):
	if impact.length() * enemy_stats.knockback_multiplier > 15:
		if state == "knocked":
			velocity = velocity + (impact * enemy_stats.knockback_multiplier)
		else:
			if hit_enemies:
				set_collision_mask_value(2, true)
			set_state("knocked")
			velocity = impact * enemy_stats.knockback_multiplier
			
func leave_knocked():
	set_state(previous_state)
	velocity = Vector2(0, 0)
	set_collision_mask_value(2, false)
#endregion


#region VISUALS

func look_towards_wizard():
	##Assumes sprite looks left by default. mayb
	if get_wizard_node().global_position.x > global_position.x:
		$Sprite.flip_h = true
	elif get_wizard_node().global_position.x < global_position.x:
		$Sprite.flip_h = false
#endregion
