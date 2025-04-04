extends Condition
class_name DamageOverTimeCondition
##damage done per second with this condition
@export var damage_per_second:float
##damage type of damage dealt by this condition
@export var damage_type:DamageType

func run_condition(body:PhysicsBody2D, delta:float):
	body.take_damage(damage_per_second * delta, damage_type)
