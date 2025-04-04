extends Condition
class_name DamageOverTimeCondition
##Damage done per second with this condition
@export var damage_per_second:float
##Damage type of damage dealt by this condition
@export var damage_type:DamageType
##how much a stack of this condition will change the colour, if at all. This colour is added to modulate
@export var colour_shift:Color = Color(0, 0, 0, 0)

func run_condition(body:PhysicsBody2D, delta:float):
	body.take_damage(damage_per_second * delta, damage_type)

func on_apply(body:PhysicsBody2D):
	body.modulate += colour_shift

func on_remove(body:PhysicsBody2D):
	body.modulate -= colour_shift
