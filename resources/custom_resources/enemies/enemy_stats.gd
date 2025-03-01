class_name EnemyStats
extends Resource

@export_group("Stats")
##The highest the enemies HP can be, and what it starts as.
@export var max_hp:int
##How far it can travel in a straight line in a second
@export var speed:int
##Impact from projectiles will be multiplied by this, 0 is none, 1 is standard, 2 is double, ect.
@export var knockback_resistance:float
