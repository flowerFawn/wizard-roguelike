extends "res://scripts/spells/base_spell.gd"



func cast():
	get_wizard_node().set_collision_layer_value(4, false)

func cast_key_released():
	get_wizard_node().set_collision_layer_value(4, true)
