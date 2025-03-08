extends Button


func _ready() -> void:
	connect("pressed", make_spell_selector_finalise)



func make_spell_selector_finalise():
	#gets the control root of the spell selector stuff
	#shouldn't be more than the single one, if there is something has gone wrong, but shouldn't matter
	get_tree().get_nodes_in_group(&"Spell Selector Root")[0].finalise_spell_selection()
