extends TextureRect

var current_spell:Spell
const PLAYER_SLOT = true

func _ready() -> void:
	current_spell = WizardInfo.equipped_spells[get_index()]
	display_spell()


func _get_drag_data(_at_position: Vector2) -> Variant:
	var _data = current_spell
	var preview_centre = Control.new()
	var preview = TextureRect.new()
	preview.texture = $SpellIcon.texture
	preview.rotation_degrees = 10
	preview.size = Vector2(200, 200)
	preview.position = Vector2(-100, -100)
	preview_centre.add_child(preview)
	set_drag_preview(preview_centre)
	return self

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	var new_spell
	if current_spell != data.current_spell:
		new_spell = data.current_spell
		if is_only_single_spell_takeable() and not data.PLAYER_SLOT:
			get_tree().call_group(&"pickable_spells", "lose_spell_choice")
			remove_only_single_spell_takeable()
		data.change_spell(current_spell)
		change_spell(new_spell)

	
	
func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	#spells have to be different to be dropped. idk if I'll keep this
	#_drop_data() also stops spells from being swapped if the same
	#but this one makes it clear to the player as it doesn't allow it to be dropped
	if data.current_spell != current_spell:
		return true
	else:
		return false
func change_spell(new_spell):
	current_spell = new_spell
	WizardInfo.equipped_spells[get_index()] = new_spell
	display_spell()

func display_spell():
	$SpellIcon.texture = current_spell.icon

func is_only_single_spell_takeable():
	#gets the control root of the scene
	return get_parent().get_parent().get_parent().single_spell_takeable

func remove_only_single_spell_takeable():
	#gets the control root of the scene
	get_parent().get_parent().get_parent().single_spell_takeable = false
