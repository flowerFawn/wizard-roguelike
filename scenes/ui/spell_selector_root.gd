extends Control

@export var single_spell_takeable:bool = false
#@export var possible_gambled_spells: SpellList
var r = RandomNumberGenerator.new()


	
func set_spells(gamble_for_spells:bool, spell_list:SpellList):
	var choosable_spells:Array[Spell]

	choosable_spells = get_spells_from_list_or_gamble(gamble_for_spells, spell_list)
	set_spell_selector_spells(choosable_spells)

func gamble_spells(possible_spells:Array[Spell]):
	const SPELLS_TO_BE_CHOSEN_FROM_COUNT:int = 3
	var gambled_spells:Array[Spell] = []
	
	for _x in range(SPELLS_TO_BE_CHOSEN_FROM_COUNT):
		#takes a random spell from the list and removes it from the list, to avoid duplicates
		gambled_spells.append(possible_spells.pop_at(randi_range(0, len(possible_spells) - 1)))
		
		#deprecated, would allow duplicate spells
		#gambled_spells.append(possible_spells.pick_random())
	return gambled_spells


			
func set_spell_selector_spells(choosable_spells:Array[Spell]):
	const SPELLS_TO_BE_CHOSEN_FROM_COUNT:int = 3
	var spell_selectors:Array[Node]
	
	spell_selectors = $VBoxContainer/HBoxContainer.get_children()
	for i in range(SPELLS_TO_BE_CHOSEN_FROM_COUNT):
			spell_selectors[i].change_spell(choosable_spells[i])
			
func get_spells_from_list_or_gamble(gamble_for_spells:bool, spell_list:SpellList):
	if gamble_for_spells:
		return gamble_spells(spell_list.spell_list)
	else:
		return spell_list.spell_list
			
