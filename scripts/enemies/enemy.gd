extends StaticBody2D
class_name Enemy
var state:String = "idle"
var velocity:Vector2 = Vector2(0, 0)
@export var enemy_stats: EnemyStats

var current_hp:int 

func _ready():
	current_hp = enemy_stats.max_hp
	
func knock(impact):
	state = "knocked"
	velocity = velocity + (impact * enemy_stats.knockback_resistance)
	

func _physics_process(delta: float) -> void:
	#print(velocity)
	if state == "idle":
		pass
	if state == "knocked":
		knocked_state(delta)
	if state == "moving":
		moving_state(delta)

#region STATE FUNCTION
func moving_state(delta):
	velocity = get_vector_to_path_point(enemy_stats.speed)
	move_and_collide(velocity * delta)

func knocked_state(delta):
	velocity = decay_current_velocity(velocity, delta)
	#the move_and_collide in this if statement makes them move
	#if it doesn't collide then move_and_collide returns null, so it stops if it hits something
	if velocity.length() < 10 or move_and_collide(velocity * delta) != null:
		state = "idle"
		velocity = Vector2(0, 0)
#endregion



func decay_current_velocity(start_velocity:Vector2, delta:float):
	return start_velocity - Vector2(10, 0).rotated(start_velocity.angle()) * delta

func take_damage(damage, damage_type):
	current_hp -= damage


func set_pathfinding_target_position(target:Vector2):
	$PathfindingAgent.set_target_position(target)
	
func get_next_path_point():
	return $PathfindingAgent.get_next_path_position()

func get_vector_to_path_point(speed):
	return Vector2(speed, 0).rotated(get_angle_to(get_next_path_point()))
