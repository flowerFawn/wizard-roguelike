extends Area2D


func _ready() -> void:
	connect("body_entered", set_body_spell)
	
func set_body_spell(body):
	print("a")
	body.change_spell_slot(load("res://resources/custom_resources/spells/crystal_shard.tres"), 1)
