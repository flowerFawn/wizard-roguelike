extends Area2D

@export var tome_settings:TomeSettings

func _ready() -> void:
	connect("body_entered", on_body_entered)
	
func on_body_entered(body):
	if body.is_in_group(&"Wizard"):
		get_spell_selector_control().start_selection(tome_settings.gambling_tome, \
		tome_settings.spell_list, tome_settings.option_count, tome_settings.single_spell_takeable)
		queue_free()
		
		
func get_spell_selector_control():
	#should get the control of the spell selector
	#if there is more than one that's strange, and it shouldn't be 
	return get_tree().get_nodes_in_group(&"Spell Selector Root")[0]
