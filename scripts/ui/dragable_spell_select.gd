extends TextureRect

@export var spell:Spell

func _ready() -> void:
	display_spell()
	
func _get_drag_data(at_position: Vector2) -> Variant:
	var data = spell
	var prev = TextureRect.new()
	prev.texture = texture
	set_drag_preview(prev)
	return self

func change_spell(new_spell):
	spell = new_spell
	display_spell()

func display_spell():
	texture = spell.icon

func lose_spell_choice():
	change_spell(load("res://resources/custom_resources/spells/blank_spell.tres"))
	display_spell()
