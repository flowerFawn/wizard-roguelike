extends Control

@export var single_spell_takeable:bool = false
var blank_spell_list:SpellList = preload("res://resources/custom_resources/spell_lists/blank_spells.tres")
#@export var possible_gambled_spells: SpellList
var r = RandomNumberGenerator.new()


	
func set_spells(gamble_for_spells:bool, spell_list:SpellList, single_spell_only:bool=true):
	var choosable_spells:Array[Spell]
	var spells

	choosable_spells = get_spells_from_list_or_gamble(gamble_for_spells, spell_list)
	set_spell_selector_spells(choosable_spells)
	single_spell_takeable = single_spell_only

func gamble_spells(possible_spells:Array[Spell]):
	const SPELLS_TO_BE_CHOSEN_FROM_COUNT:int = 3
	var possible_spells_to_pick:Array[Spell]
	#this means it is seperate from the resource (for some reason it's all references back to the resource?)
	#this stops a bug where once a spell was found once it could not be found again
	#and a list could become below 3 spells
	possible_spells_to_pick.assign(possible_spells)
	var gambled_spells:Array[Spell] = []
	for _x in range(SPELLS_TO_BE_CHOSEN_FROM_COUNT):
		#takes a random spell from the list and removes it from the list, to avoid duplicates
		gambled_spells.append(possible_spells_to_pick.pop_at(randi_range(0, len(possible_spells_to_pick) - 1)))
		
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
			

func finalise_spell_selection():
	#gets the canvaslayer that contains the spell selection
	get_parent().visible = false
	#should only be one wizard, if this changes use an if statement or something
	get_tree().get_nodes_in_group(&"Wizard")[0].set_spells_from_wizardinfo()
	#makes all the spells blank when it goes just incase
	set_spells(false, blank_spell_list)
	get_tree().paused = false
	
	
func start_selection(gambling:bool, spell_list:SpellList, single_spell_takeable:bool):
	get_tree().paused = true
	#gets the canvaslayer that contains the spell selection
	get_parent().visible = true
	set_spells(gambling, spell_list, single_spell_takeable)
