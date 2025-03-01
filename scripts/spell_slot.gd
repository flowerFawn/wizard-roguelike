extends Node2D
var spell_script_handler
@export var equipped_spell: Spell

func _ready() -> void:
	set_spell()
	
func try_cast_equipped():
	spell_script_handler.try_cast()

func set_spell():
	spell_script_handler = get_child(0)
	spell_script_handler.set_script(equipped_spell.spell_script)
	spell_script_handler.spell_stats = equipped_spell

func change_spell(new_spell:Spell):
	equipped_spell = new_spell
	set_spell()
