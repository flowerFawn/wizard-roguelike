class_name ProjectileStats
extends Resource


@export_group("Movement")
##How much the projectile will move (rotated by rotation) per second
@export var speed:float
##How many times the projectile will hit an enemy without despawning. If set to -1 then will never despawn for this reason. Projectiles will always despawn upon colliding with the environment
@export var pierce:int = 0
##What percent, as a multiplier, the speed will increase by each second
@export var speed_gain:float
##What rotation (half in either direction) the projectile can go from it's spawn position at ready
@export var inaccuracy:int
##How far the projectile will travel before destroying itself. Will never destroy itself for this reason if this is set to 0
@export var decay_distance:int = 0
##How long the projectile will exist in the tree for before destroying itself. Will never destroy itself for this reason if this is set to 0
@export var decay_time:int = 0


@export_group("Impact")
##The script loaded onto the root of the projectile scene.
@export var projectile_script:Script = preload("res://scripts/projectile_scripts/basic_bolt.gd")
##How far and enemy will be moved (rotated by rotation) when hit. Enemies regain control at <10 total speed.
@export var impact:float
##How much damage will be done to the enemy. This will be multiplied by the damage multiplier of the type.
@export var damage:float
##If true the projectile will multiply it's damage based on speed when hitting (speed / start_speed).
@export var change_damage_based_on_speed:bool = true
##The type of damage done by the projectile
@export_enum(&"Fire", &"Ice", &"Mana",&"Physical") var damage_type:String
##Which groups the projectile will affect. Environment, Enemy, Wizard.
@export var targeted_groups:Array[String]

@export_group("Appearance & Size")
##Radius of the circle that makes up the hitbox
@export var hitbox_radius:int
##Texture that is used for the projectile
@export var texture:Texture2D
