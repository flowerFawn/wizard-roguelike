extends Condition
class_name SlowCondition

@export var slow_multiplier:float

func apply_condition(body:Enemy, delta):
	body.speed_this_frame *= slow_multiplier
