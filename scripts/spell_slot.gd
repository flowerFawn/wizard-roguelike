extends Node2D
@export var equipped_spell: Spell

func _ready() -> void:
	set_spell()
	
func try_cast_equipped():
	$SpellScript.try_cast()
	
func cast_key_released():
	$SpellScript.cast_key_released()

func set_spell():
	$SpellScript.set_script(equipped_spell.spell_script)
	$SpellScript.spell_stats = equipped_spell

func change_spell(new_spell:Spell):
	equipped_spell = new_spell
	set_spell()
