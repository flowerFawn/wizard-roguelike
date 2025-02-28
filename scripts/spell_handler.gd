extends Node2D

#func _physics_process(delta: float) -> void:
	

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("Spell 1"):
		$Spell1.try_cast_equipped()
