extends "res://scripts/spells/basic_projectile_spell.gd"
##Spell Stat Requirements: Projectile



func cast():
	var firebolt_instance
	firebolt_instance = instantiate_projectile(spell_stats.projectile)
	firebolt_instance = place_projectile_at_wizard(firebolt_instance)
	firebolt_instance = aim_projectile(firebolt_instance, get_global_mouse_position())
	spawn_projectile(firebolt_instance)
	start_cooldown(spell_stats.cooldown)
