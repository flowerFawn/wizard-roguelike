class_name GenerationSettings
extends Resource

##The amount of encounter cells that will be generated. Does not include reward cells
@export var encounter_cell_count:int
##The amount of encounter cells that will pass before a reward cell is generated. eg 3 means after 3 encounter cells a reward cell is generated
@export var reward_cell_proportion:int
##The amount reward cells are offset from their proportion. Should not be higher than proportion.
##Should be negative to move rewards forward, positive to move backwards
@export var reward_offset:int
##The first cell to be added at the level generator nodes position, before any possible cells. Not counted in cell_count
@export var start_cell:PackedScene
##The cells (as PackedScenes) that can be chosen.
@export var possible_cells:Array[PackedScene]
##The cells (as PackedScenes) that will be inserted based on reward cell proportion
@export var reward_cells:Array[PackedScene]
##The cell (as a PackedScene) that will be added as the very final cell. Not counted in cell_count
@export var final_cell:PackedScene
##Points used to decide which enemies are spawned, the more points the more powerful the spawned enemies will be. This many danger points is given to each cell. Does not affect amount of enemies
@export var danger_points:int
##List of enemies that can be spawned by spawners
@export var possible_enemies:Array[PackedScene]
