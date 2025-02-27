extends "res://scripts/spells/base_spell.gd"



func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass

func instantiate_projectile(projectile_scene:String):
	var projectile_instance = load(projectile_scene).instantiate()
	return projectile_instance

##target position should be global
func aim_projectile(projectile_instance, target:Vector2):
	projectile_instance.rotation = projectile_instance.get_angle_to(target)
	return projectile_instance


func spawn_projectile(projectile_instance):
	get_projectile_holder_node().add_child(projectile_instance)


func place_projectile_at_wizard(projectile_instance):
	projectile_instance.global_position = get_parent().get_parent().global_position #gets position of wizard
	return projectile_instance
