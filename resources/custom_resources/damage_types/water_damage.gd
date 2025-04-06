extends DamageType
class_name WaterDamage

func apply_damage_effects(body:PhysicsBody2D, _base_damage:float):
	if body is Enemy:
		body.remove_conditions_with_tag(&"Fire", 1)
