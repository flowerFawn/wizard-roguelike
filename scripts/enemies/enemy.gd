extends StaticBody2D
class_name Enemy
var state:String = "idle"
var velocity:Vector2 = Vector2(0, 0)
@export var enemy_stats: EnemyStats

var current_hp:int 

func _ready():
	current_hp = enemy_stats.max_hp
	
func knock(impact):
	print(impact)
	if impact.length() * enemy_stats.knockback_resistance > 15:
		if state == "knocked":
			velocity = velocity + (impact * enemy_stats.knockback_resistance)
		else:
			state = "knocked"
			velocity = impact * enemy_stats.knockback_resistance
	

func _physics_process(delta: float) -> void:
	#print(velocity)
	if state == "idle":
		idle_state(delta)
	elif state == "knocked":
		knocked_state(delta)
	elif state == "aware":
		aware_state(delta)

#region STATE FUNCTION
func idle_state(delta):
	aim_length_limited_raycast(get_wizard_node().global_position - global_position)
	if is_wizard_in_los():
		#that's where the wizard is
		become_aware_of_wizard($RayCast.get_collider().global_position)


func aware_state(delta):
	aim_length_limited_raycast(get_wizard_node().global_position - global_position)
	if is_wizard_in_los():
		set_pathfinding_target_position($RayCast.get_collider().global_position)
	velocity = get_vector_to_path_point(enemy_stats.speed)
	move_and_collide(velocity * delta)


func knocked_state(delta):
	const DECAY_AMOUNT:int = 50
	velocity = decay_current_velocity(velocity, delta, DECAY_AMOUNT)
	#the move_and_collide in this if statement makes them move
	#if it doesn't collide then move_and_collide returns null, so it stops if it hits something
	if velocity.length() < 10:
		state = "idle"
		velocity = Vector2(0, 0)
	if  move_and_collide(velocity * delta) != null:
		state = "idle"
		take_damage(velocity.length() / 2, &"Physical")
#endregion

#region PATHFINDING
func set_pathfinding_target_position(target:Vector2):
	$PathfindingAgent.set_target_position(target)
	
func get_next_path_point():
	return $PathfindingAgent.get_next_path_position()

func get_vector_to_path_point(speed):
	return Vector2(speed, 0).rotated(get_angle_to(get_next_path_point()))
#endregion

func decay_current_velocity(start_velocity:Vector2, delta:float, decay_amount:int):
	return start_velocity - Vector2(decay_amount, 0).rotated(start_velocity.angle()) * delta

func take_damage(damage:int, damage_type:StringName):
	current_hp -= damage
	
func aim_length_limited_raycast(target):
	$RayCast.target_position = target
	$RayCast.target_position = $RayCast.target_position.limit_length(250)
	
##line of sight
func is_wizard_in_los():
	if $RayCast.get_collider() != null:
		if $RayCast.get_collider().is_in_group("Wizard"):
			return true
	
	
#region GETTERS
func get_wizard_node():
	return get_parent().get_node("Wizard")
#endregion
	
#region STATE CHANGES
func become_aware_of_wizard(wizard_position:Vector2):
	set_pathfinding_target_position(wizard_position)
	state = "aware"

#endregion
