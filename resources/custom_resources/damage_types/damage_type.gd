extends Resource
class_name DamageType

func get_dealt_damage(body:PhysicsBody2D, base_damage:float) -> float:
	var dealt_damage = base_damage
	return dealt_damage
	
func apply_damage_effects(body:PhysicsBody2D, _base_damage:float) -> void:
	pass
