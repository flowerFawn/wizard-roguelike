class_name DamageType
extends Resource

@export var effects = &"fire"
@export var damage_multiplier:float = 1

func _init(default_damage_multiplier = 1):
	damage_multiplier = default_damage_multiplier

func calculate_damage(base_damage):
	return base_damage * damage_multiplier
