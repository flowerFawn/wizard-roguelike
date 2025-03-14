extends "res://scripts/spells/basic_projectile_spell.gd"

func cast():
	var whirlwind_instance:Node2D
	whirlwind_instance = instantiate_projectile(spell_stats.projectile)
	whirlwind_instance = place_projectile_at_wizard(whirlwind_instance)
	whirlwind_instance.projectile_stats = spell_stats.projectile_stats
	spawn_projectile(whirlwind_instance)
	start_cooldown(spell_stats.cooldown)
	spend_mana(spell_stats.mana_cost)
