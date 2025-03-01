extends Control

@export var single_spell_takeable:bool = false
@export var possible_gambled_spells: SpellList

func gamble_spells():
	for spell_option in $VBoxContainer/HBoxContainer.get_children():
		spell_option.change_spell(possible_gambled_spells.spell_list.pick_random())
