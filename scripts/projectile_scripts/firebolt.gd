extends "res://scripts/projectile_scripts/basic_bolt.gd"

var texture = preload("res://assets/projectile_sprites/effects/explosion_placeholder.png")

func on_hit_effect(_body):
	const EXPLOSION_RADIUS = 40
	const EXPLOSION_DAMAGE = 10
	var enemies_in_radius:Array[Node] = get_enemies_in_radius(EXPLOSION_RADIUS)
	for enemy in enemies_in_radius:
		enemy.take_damage(EXPLOSION_DAMAGE, LoadedResources.DAMAGE_TYPES_DICT[&"Fire"])

func prepare_to_destroy_self(from_hit:bool=false):
	being_destroyed = true
	if from_hit:
		get_node("Collision").call_deferred("set_disabled", true)
		visible = false
		await create_fading_effect_at_projectile(texture, 0.2, 0.1)
		destroy_self()
	else:
		destroy_self()
	
