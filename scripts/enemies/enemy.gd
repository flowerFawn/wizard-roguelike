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
	velocity = velocity + impact
	

func _physics_process(delta: float) -> void:
	#print(velocity)
	if state == "idle":
		pass
	if state == "knocked":
		velocity = decay_current_velocity(velocity, delta)
		if velocity.length() < 10:
			state = "idle"
			velocity = Vector2(0, 0)
	move_and_collide(velocity * delta)

func decay_current_velocity(start_velocity:Vector2, delta:float):
	return start_velocity - Vector2(10, 0).rotated(start_velocity.angle()) * delta

func take_damage(damage, damage_type):
	current_hp -= damage
	print(current_hp)
