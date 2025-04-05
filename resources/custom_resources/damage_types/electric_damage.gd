extends DamageType
class_name ElectricDamage

func get_dealt_damage(body:PhysicsBody2D, base_damage) -> float:
	var dealt_damage:float = base_damage
	if body is Enemy:
		dealt_damage = base_damage * (1.1 ** body.get_amount_of_conditions_with_tag(&"Wet"))
	return dealt_damage
