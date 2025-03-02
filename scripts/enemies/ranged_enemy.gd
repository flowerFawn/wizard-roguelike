extends Enemy


var on_projectile_cooldown:bool = false


func get_new_target_position():
	const GOAL_DISTANCE_FROM_WIZARD = 200
	return last_known_wizard_position - Vector2(GOAL_DISTANCE_FROM_WIZARD, 0).rotated(\
	global_position.angle_to_point(last_known_wizard_position))

func aware_actions():
	if not on_projectile_cooldown:
		shoot_projectile()
		

func shoot_projectile():
	var projectile_instance:Node
	projectile_instance = instantiate_projectile(enemy_stats.projectile)
	projectile_instance.projectile_stats = enemy_stats.projectile_stats
	projectile_instance = place_projectile_at_enemy(projectile_instance)
	projectile_instance = aim_projectile(projectile_instance, last_known_wizard_position)
	spawn_projectile(projectile_instance)
	start_cooldown(enemy_stats.projectile_cooldown)



#region PROJECTILE
func instantiate_projectile(projectile_scene:PackedScene):
	return projectile_scene.instantiate()

##target position should be global
func aim_projectile(projectile_instance, target:Vector2):
	projectile_instance.rotation = projectile_instance.get_angle_to(target)
	return projectile_instance


func spawn_projectile(projectile_instance):
	get_projectile_holder_node().add_child(projectile_instance)


func place_projectile_at_enemy(projectile_instance):
	projectile_instance.global_position = global_position
	return projectile_instance
	
#endregion
	
func start_cooldown(cooldown_time):
	on_projectile_cooldown = true
	await get_tree().create_timer(cooldown_time).timeout
	on_projectile_cooldown = false
	
	
func get_projectile_holder_node():
	return get_tree().get_nodes_in_group(&"Projectile Holder")[0]
	
