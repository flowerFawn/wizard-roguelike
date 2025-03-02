extends Node2D
class_name SpellScript

var is_on_cooldown = false
var spell_stats: Spell
func try_cast():
	if not is_on_cooldown:
		cast()


func get_projectile_holder_node():
	#returns the first projectile holder node in the array
	#there should only be one, but idk something might get messed up
	return get_tree().get_nodes_in_group(&"Projectile Holder")[0]
	
##will only work in trees set up how they should be, with the wizard as a child of the root
func get_wizard_node():
	return get_tree().current_scene.get_node("Wizard")

##cooldown time is in seconds
func start_cooldown(cooldown_time):
	is_on_cooldown = true
	await get_tree().create_timer(cooldown_time).timeout
	is_on_cooldown = false
	
func cast():
	pass
