extends Node

var equipped_spells:Array[Spell] = []

func  _ready() -> void:
	equipped_spells.resize(5)
	equipped_spells.fill(load("res://resources/custom_resources/spells/blank_spell.tres"))
