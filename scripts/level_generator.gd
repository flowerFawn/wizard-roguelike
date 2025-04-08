extends Node2D

@export var level_generation_settings: GenerationSettings
func _ready() -> void:
	sort_enemy_list()
	var chosen_cells:Array[PackedScene] = []
	chosen_cells = get_random_encounter_cells()
	
	if level_generation_settings.reward_cell_proportion != 0:
		chosen_cells = get_chosen_cells_with_inserted_reward_cells(chosen_cells)
		
	add_chosen_cells(chosen_cells)

	#I have no idea why this works and only fills in the tilemap area
	#but it does. so don't mess it up ig?
	#needs navigation on the tilemap for it to work
	#just apply a full thing to each tilemap and because they're disabled the navigation region handles it all I think
	for navigation_layer in get_parent().get_node("NavigationLayers").get_children():
		navigation_layer.bake_navigation_polygon()


#region CELL GENERATION
func add_chosen_cells(chosen_cells) -> void:
	var link_point:Node2D = self
	link_point = create_cell(level_generation_settings.start_cell.instantiate(), link_point)
	for cell in chosen_cells:
		link_point = create_cell(cell.instantiate(), link_point)
	create_cell(level_generation_settings.final_cell.instantiate(), link_point)


func get_chosen_cells_with_inserted_reward_cells(chosen_cells) -> Array[PackedScene]:
	var offset_from_rewards:int = 0
	for i in range(level_generation_settings.reward_cell_proportion, \
	(level_generation_settings.encounter_cell_count + 1) \
	,level_generation_settings.reward_cell_proportion):
		chosen_cells.insert(i + offset_from_rewards - level_generation_settings.reward_offset,\
		level_generation_settings.reward_cells.pick_random())
		offset_from_rewards += 1
	return chosen_cells


func get_random_encounter_cells() -> Array[PackedScene]:
	var chosen_cells:Array[PackedScene] = []
	for _i in range(level_generation_settings.encounter_cell_count):
		chosen_cells.append(level_generation_settings.possible_cells.pick_random())
	return chosen_cells


#returns the link_point
func create_cell(cell:Node2D, link_point:Node2D):
	var cell_instance:Node2D
	cell_instance = cell
	$Cells.add_child(cell_instance)
	cell_instance.global_position = link_point.global_position
	if cell_instance.get_node("EnemySpawns").get_child_count() >= 1:
		populate_cell(cell_instance, true)

	return cell_instance.get_node("LinkPoint")

#endregion

#region ENEMY SPAWNS
func populate_cell(cell_instance, random:bool=true):
	var danger_points:int = level_generation_settings.danger_points
	var enemy_spawners:Array[Node] = cell_instance.get_node("EnemySpawns").get_children()
	while danger_points > 0:
		if random:
			for enemy_spawner in enemy_spawners:
				danger_points = spawn_random_enemy(danger_points, enemy_spawner.global_position)
		else:
			for enemy_spawner in enemy_spawners:
				danger_points = spawn_enemy_with_points(danger_points, enemy_spawner.global_position)
			
			

		
func spawn_enemy_with_points(danger_points:int, spawn_position:Vector2):
	var enemy_instance:Node
	var can_afford_any_spawn:bool = false
	for enemy in level_generation_settings.possible_enemies:
		if get_danger_points(enemy) <= danger_points:
			enemy_instance = enemy.instantiate()
			can_afford_any_spawn = true
			break
	if not can_afford_any_spawn:
		danger_points = 0
		enemy_instance = get_lowest_danger_enemy().instantiate()
	if can_afford_any_spawn:
		add_enemy_to_scene(enemy_instance, spawn_position)
		danger_points -= enemy_instance.get_node("Enemy").enemy_stats.danger_points
	return danger_points
	
func spawn_random_enemy(danger_points:int, spawn_position:Vector2):
	var enemy_instance:Node
	enemy_instance = level_generation_settings.possible_enemies.pick_random().instantiate()
	if danger_points >= enemy_instance.get_node("Enemy").enemy_stats.danger_points:
		add_enemy_to_scene(enemy_instance, spawn_position)
		danger_points -= enemy_instance.get_node("Enemy").enemy_stats.danger_points
	else:
		enemy_instance.free()
		if danger_points < get_danger_points(get_lowest_danger_enemy()):
			danger_points = 0
	return danger_points
	
	
func add_enemy_to_scene(enemy, spawn_position):
	enemy.global_position = spawn_position
	get_enemy_holder().add_child(enemy)

func get_enemy_holder():
	#should only be one enemy holder, which this will return
	return get_tree().get_nodes_in_group(&"Enemy Holder")[0]

func get_lowest_danger_enemy():
	return level_generation_settings.possible_enemies[\
	len(level_generation_settings.possible_enemies) - 1]



func sort_enemy_list():
	level_generation_settings.possible_enemies.sort_custom(sort_by_danger_points)

func sort_by_danger_points(a, b):
	#sorts in descending order
	if get_danger_points(a) < get_danger_points(b):
		return false
	else:
		return true


func get_danger_points(enemy_packed_scene:PackedScene):
	#instances them to get their danger points
	#probably inefficient but idk any other way
	#make it better if you can
	var enemy_as_instance:Node = enemy_packed_scene.instantiate()
	var danger_points:int = enemy_as_instance.get_node("Enemy").enemy_stats.danger_points
	enemy_as_instance.free()
	return danger_points
#endregion
