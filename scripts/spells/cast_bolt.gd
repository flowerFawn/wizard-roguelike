extends "res://scripts/spells/basic_projectile_spell.gd"
##Spell Stat Requirements: Projectile



func cast():
	var bolt_instance
	bolt_instance = instantiate_projectile(spell_stats.projectile)
	bolt_instance.set_script(spell_stats.projectile_stats.projectile_script)
	bolt_instance.projectile_stats = spell_stats.projectile_stats
	bolt_instance = place_projectile_at_wizard(bolt_instance)
	bolt_instance = aim_projectile(bolt_instance, get_global_mouse_position())
	spawn_projectile(bolt_instance)
	start_cooldown(spell_stats.cooldown)
	spend_mana(spell_stats.mana_cost)
