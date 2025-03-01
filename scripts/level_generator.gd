extends Node2D

@export var level_generation_settings: GenerationSettings
func _ready() -> void:
	var link_point = self
	var cell_instance:Node
	for i in range(level_generation_settings.cell_count):
		cell_instance = level_generation_settings.possible_cells.pick_random().instantiate()
		cell_instance.global_position = link_point.global_position
		$Cells.add_child(cell_instance)
		link_point = cell_instance.get_node("LinkPoint")
		
