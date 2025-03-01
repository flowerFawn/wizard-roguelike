extends Button

@export var scene_to_load:PackedScene

func _ready() -> void:
	connect("pressed", load_new_scene)
	

func load_new_scene():
	get_tree().change_scene_to_packed(scene_to_load)
