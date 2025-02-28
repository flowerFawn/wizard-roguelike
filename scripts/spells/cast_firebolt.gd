extends "res://scripts/spells/basic_projectile_spell.gd"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func cast():
	var firebolt_instance
	firebolt_instance = instantiate_projectile("res://scenes/projectiles/firebolt.tscn")
	firebolt_instance = place_projectile_at_wizard(firebolt_instance)
	firebolt_instance = aim_projectile(firebolt_instance, get_global_mouse_position())
	spawn_projectile(firebolt_instance)
	start_cooldown(spell_stats.cooldown)
