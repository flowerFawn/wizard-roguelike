class_name GenerationSettings
extends Resource

##The amount of cells that will be generated
@export var cell_count:int
##The cells (as PackedScenes) that can be chosen
@export var possible_cells:Array[PackedScene]
##Points used to decide which enemies are spawned, the more points the more powerful the spawned enemies will be. This many danger points is given to each cell. Does not affect amount of enemies
@export var danger_points:int
##List of enemies that can be spawned by spawners
@export var possible_enemies:Array[PackedScene]
