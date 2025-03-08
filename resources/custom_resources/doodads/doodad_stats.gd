extends Resource
class_name DoodadStats

@export_group("Effects")
##The script that will be loaded to the Doodad
@export var doodad_script:Script = preload("res://scripts/doodads/doodad.gd")
##How much damage has to be done for the object to be destroyed. Will never be destroyed if this is 0
@export var health:float = 0

@export_group("Movement")
##How much the impact done to it is multiplied by, as a multiplier
@export var knockback_multiplier:float = 1
##If false the doodad can only be affected by spells that move it, not projectiles that would knock it
@export var immovable_by_projectile:bool = false
##Amount as an integer that an object will slow when being knocked per second
@export var friction_when_knocked:int = 50

@export_group("Appearance")
##The texture that is loaded for the doodad
@export var sprite:Texture2D
##The size of the circle collision of the doodad
@export var hitbox_radius:int = 10
