extends Area2D

@export var spell_list:SpellList
@export var gambling_tome:bool = true
@export var single_spell_takeable:bool = true
func _ready() -> void:
	connect("body_entered", on_body_entered)
	
func on_body_entered(body):
	if body.is_in_group(&"Wizard"):
		get_spell_selector_control().start_selection(gambling_tome, spell_list, single_spell_takeable)
		queue_free()
		
		
func get_spell_selector_control():
	#should get the control of the spell selector
	#if there is more than one that's strange, and it shouldn't be 
	return get_tree().get_nodes_in_group(&"Spell Selector Root")[0]
