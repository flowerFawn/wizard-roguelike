extends Control

@export var single_spell_takeable:bool = false
var blank_spell_list:SpellList = preload("res://resources/custom_resources/spell_lists/blank_spells.tres")
var blank_spell:Spell = preload("res://resources/custom_resources/spells/blank_spell.tres")
var draggable_spell_selector_scene:PackedScene = preload("res://scenes/ui/spell_selector/draggable_spell_selector.tscn")
#@export var possible_gambled_spells: SpellList
var r = RandomNumberGenerator.new()


	
func set_spells(gamble_for_spells:bool, spell_list:SpellList, option_count:int, single_spell_only:bool=true):
	var choosable_spells:Array[Spell]
	
	choosable_spells = get_spells_from_list_or_gamble(gamble_for_spells, spell_list, option_count)
	if gamble_for_spells:
		set_spell_selector_spells(choosable_spells, option_count)
	else:
		set_spell_selector_spells(choosable_spells, len(spell_list.spell_list))
	single_spell_takeable = single_spell_only

func gamble_spells(possible_spells:Array[Spell], option_count):
	var possible_spells_to_pick:Array[Spell]
	#this means it is seperate from the resource (for some reason it's all references back to the resource?)
	#this stops a bug where once a spell was found once it could not be found again
	#and a list could become below 3 spells
	possible_spells_to_pick.assign(possible_spells)
	var gambled_spells:Array[Spell] = []
	for _x in range(option_count):
		#takes a random spell from the list and removes it from the list, to avoid duplicates
		if len(possible_spells_to_pick) > 0:
			gambled_spells.append(possible_spells_to_pick.pop_at(randi_range(0, len(possible_spells_to_pick) - 1)))
		else:
			gambled_spells.append(blank_spell)
		#deprecated, would allow duplicate spells
		#gambled_spells.append(possible_spells.pick_random())
	return gambled_spells


			
func set_spell_selector_spells(choosable_spells:Array[Spell], spell_option_count:int):
	var spell_selectors:Array[Node]
	create_spell_selectors(spell_option_count)
	spell_selectors = %DragableSpellGrid.get_children()
	for i in range(spell_option_count):
		if len(choosable_spells) - 1 >= i:
			spell_selectors[i].change_spell(choosable_spells[i])
		else:
			spell_selectors[i].change_spell(blank_spell)
			
func get_spells_from_list_or_gamble(gamble_for_spells:bool, spell_list:SpellList, option_count:int):
	if gamble_for_spells:
		return gamble_spells(spell_list.spell_list, option_count)
	else:
		return spell_list.spell_list
			
func create_spell_selectors(spell_option_count):
	var spell_selector_instance:Node
	for _x in range(spell_option_count):
		spell_selector_instance = draggable_spell_selector_scene.instantiate()
		%DragableSpellGrid.add_child(spell_selector_instance)
			
			

func finalise_spell_selection():
	for child in %DragableSpellGrid.get_children():
		child.queue_free()
	#gets the canvaslayer that contains the spell selection
	get_parent().visible = false
	#should only be one wizard, if this changes use an if statement or something
	get_tree().get_nodes_in_group(&"Wizard")[0].set_spells_from_wizardinfo()
	get_tree().get_nodes_in_group("Wizard Gui")[0].visible = true
	get_tree().paused = false
	
	
func get_dragable_spell_selectors() -> Array[Node]:
	return %DragableSpellGrid.get_children()
	
func start_selection(gambling:bool, spell_list:SpellList, spell_option_count:int, tome_single_spell_takeable:bool):
	get_tree().paused = true
	#gets the canvaslayer that contains the spell selection
	get_parent().visible = true
	get_tree().get_nodes_in_group("Wizard Gui")[0].visible = false
	set_spells(gambling, spell_list, spell_option_count, tome_single_spell_takeable)
	
