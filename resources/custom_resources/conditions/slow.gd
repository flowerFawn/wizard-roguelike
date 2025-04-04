extends Condition
class_name SlowCondition

@export var slow_multiplier:float

func run_condition(body:PhysicsBody2D, delta:float):
	body.speed_this_frame *= slow_multiplier
