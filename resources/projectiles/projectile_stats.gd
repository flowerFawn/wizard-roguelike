class_name ProjectileStats
extends Resource


@export_group("Movement")
##how much the projectile will move (rotated by rotation) per second
@export var speed:float

@export_group("Impact")
##How far and enemy will be moved (rotated by rotation) when hit. Enemies regain control at <10 total speed
@export var impact:float
##How much damage will be done to the enemy. This will be multiplied by the damage multiplier of the type
@export var damage:float
##The type of damage done by the projectile
@export_enum(&"Fire", &"Ice", &"Physical") var damage_type:String
##Which groups the projectile will affect. Environment, Enemy, Wizard.
@export var targeted_groups:Array[String]
