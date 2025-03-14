extends "res://scripts/spells/base_spell.gd"



func cast():
	var visibility_tween:Tween
	if get_wizard_node().get_collision_layer_value(4):
		get_wizard_node().set_collision_layer_value(4, false)
		visibility_tween = create_tween()
		visibility_tween.tween_property(get_wizard_sprite_node(), "self_modulate", Color(1, 1, 1, 0.5), 0.5)
	#TODO once mana is implemented make mana be taken (multiplied by delta) each frame outside the if
	spend_mana(spell_stats.mana_cost * get_delta())
	

func cast_key_released():
	var visibility_tween:Tween
	get_wizard_node().set_collision_layer_value(4, true)
	visibility_tween = create_tween()
	visibility_tween.tween_property(get_wizard_sprite_node(), "self_modulate", Color(1, 1, 1, 1), 0.5)
