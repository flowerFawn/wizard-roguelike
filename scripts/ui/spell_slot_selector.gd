extends TextureRect

var current_spell:Spell
@export var slot:int = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_spell = WizardInfo.equipped_spells[slot - 1]
	display_spell()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _drop_data(at_position: Vector2, data: Variant) -> void:
	var new_spell
	if current_spell != data.spell:
		new_spell = data.spell
		if is_only_single_spell_takeable():
			get_tree().call_group(&"pickable_spells", "lose_spell_choice")
			remove_only_single_spell_takeable()
		data.change_spell(current_spell)
		change_spell(new_spell)

	
	
func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	#spells have to be different to be dropped. idk if I'll keep this
	#_drop_data() also stops spells from being swapped if the same
	#but this one makes it clear to the player as it doesn't allow it to be dropped
	if data.spell != current_spell:
		return true
	else:
		return false
func change_spell(new_spell):
	current_spell = new_spell
	WizardInfo.equipped_spells[slot - 1] = new_spell
	display_spell()

func display_spell():
	$SpellIcon.texture = current_spell.icon

func is_only_single_spell_takeable():
	#gets the control root of the scene
	return get_parent().get_parent().get_parent().single_spell_takeable

func remove_only_single_spell_takeable():
	#gets the control root of the scene
	get_parent().get_parent().get_parent().single_spell_takeable = false
