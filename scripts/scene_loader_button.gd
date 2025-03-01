extends Button

@export_file var scene_to_load:String

func _ready() -> void:
	connect("pressed", load_new_scene)
	

func load_new_scene():
	get_tree().change_scene_to_packed(load(scene_to_load))
