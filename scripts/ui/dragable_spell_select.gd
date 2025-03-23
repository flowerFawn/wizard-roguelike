extends TextureRect

@export var spell:Spell

func _ready() -> void:
	display_spell()
	
func _get_drag_data(_at_position: Vector2) -> Variant:
	var _data = spell
	var preview_centre = Control.new()
	var preview = TextureRect.new()
	preview.texture = texture
	preview.rotation_degrees = 10
	preview.size = Vector2(200, 200)
	preview.position = Vector2(-100, -100)
	preview_centre.add_child(preview)
	set_drag_preview(preview_centre)
	return self

func change_spell(new_spell):
	spell = new_spell
	display_spell()

func display_spell():
	texture = spell.icon

func lose_spell_choice():
	change_spell(load("res://resources/custom_resources/spells/blank_spell.tres"))
