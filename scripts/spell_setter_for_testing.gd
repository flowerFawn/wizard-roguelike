extends Area2D


func _ready() -> void:
	connect("body_entered", set_body_spell)
	
func set_body_spell(body):
	print("a")
	body.get_node("Spells").get_node("Spell1").change_spell(load("res://resources/custom_resources/spells/firebolt.tres"))
