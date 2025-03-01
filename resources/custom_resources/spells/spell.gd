class_name Spell
extends Resource

@export_group("Effects")
##The script that is loaded and used for the spell.
@export var spell_script:Script

@export_group("Cost")
##Time to wait between casting and being able to cast again. called in the spell script, so may not be used in certain cases.
@export var cooldown:float
##How much mana is used when this spell is cast. called in the spell script so may not be used in certain cases.
@export var mana_cost:int

@export_group("Apperance")
##The icon for the spell
@export var icon: Texture2D = load("res://assets/projectile_sprites/firebolt.png")



##Only set these values if they are noted as required by the selected spell script
@export_group("As Required")
@export var projectile:PackedScene
@export var projectile_stats:ProjectileStats
