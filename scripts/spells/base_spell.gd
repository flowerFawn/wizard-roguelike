extends Node2D
class_name SpellScript

var is_on_cooldown = false
var spell_stats: Spell
func try_cast():
	if not is_on_cooldown and get_wizard_mana() > spell_stats.mana_cost:
		cast()
	else:
		cast_key_released()

func cast():
	pass
	
func cast_key_released():
	pass



##cooldown time is in seconds
func start_cooldown(cooldown_time):
	is_on_cooldown = true
	await get_tree().create_timer(cooldown_time).timeout
	is_on_cooldown = false
	
	
func spend_mana(mana_spent):
	var wizard_node:Wizard = get_wizard_node()
	wizard_node.spend_mana(mana_spent)

#region GETTERS

func get_visual_holder_node():
	return get_tree().get_nodes_in_group(&"Visual Holder")[0]

func get_projectile_holder_node():
	#returns the first projectile holder node in the array
	#there should only be one, but idk something might get messed up
	return get_tree().get_nodes_in_group(&"Projectile Holder")[0]
	
##will only work in trees set up how they should be, with the wizard as a child of the root
func get_wizard_node() -> CharacterBody2D:
	#should only be one wizard in the scene
	return get_tree().get_nodes_in_group(&"Wizard")[0]
	
func get_wizard_sprite_node() -> Sprite2D:
	return get_tree().get_nodes_in_group(&"Wizard")[0].get_node("WizardSprite")
	
	
func get_spell_slot_number() -> int:
	return int(get_parent().name.right(1))
	
func get_mana_timer() -> Timer:
	return get_tree().get_nodes_in_group(&"Wizard")[0].get_node("ManaWaitTime")
	
func get_wizard_mana() -> float:
		return get_tree().get_nodes_in_group(&"Wizard")[0].current_mana 
		
func get_delta() -> float:
	return get_process_delta_time()
#endregion
