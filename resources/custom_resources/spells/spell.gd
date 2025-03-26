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
@export_subgroup("Conditions")
##Condition that is applied
@export var applied_condition:StringName
##If the condition will be removed after a certain amount of time
@export var timed_condition:bool
##Time the condition is applied for, before being removed
@export var condition_time:float
@export_subgroup("Projectiles")
##The projectile scene that is instantiated on fire
@export var projectile:PackedScene
##The projectile stats applied to the projectile scene
@export var projectile_stats:ProjectileStats
@export_subgroup("Beams")
##If a beam does damage, it will do this much
@export var beam_damage:int
##If a spell script does not have a specific texture determined inside, it will use this texture
@export var beam_texture:Texture2D
