class_name EnemyStats
extends Resource

@export_group("Stats")
##The highest the enemies HP can be, and what it starts as.
@export var max_hp:int
##How far it can travel in a straight line in a second.
@export var speed:int
##Navigation layer it uses for navigation. 1 = normal, 2 = big.
@export var navigation_layer:int = 1
##Impact from projectiles will be multiplied by this, 0 is none, 1 is standard, 2 is double, ect.
@export var knockback_multiplier:float
##The "cost" for a level generator to spawn this enemy
@export var danger_points:int

@export_group("Effects")
##The amount of damage done when touching the player
@export var contact_damage:int
##Time after dealing contact damage that the enemy can do contact damage again
@export var contact_damage_cooldown:float



@export_group("Appearance")
##Radius of the hitbox. Normally half the width of the sprite.
@export var hitbox_radius:int = 16
##The displayed sprite of the enemy
@export var sprite:Texture2D



@export_group("Death")
##Chance (as a percentage) that the enemy will drop a tome on death.
@export var tome_chance_on_death:float = 0
##TomeSettings of a tome that is dropped on death.
@export var dropped_tome_settings:TomeSettings

##Not all enemies will need these stats
@export_group("As Required")
@export_subgroup("Projectiles")
##The projectile that will be instanced when a projectile is fired
@export var projectile:PackedScene
##The projectile stats used for the instanced projectile
@export var projectile_stats:ProjectileStats
##Time after creating a projectile that the enemy cannot fire for, in seconds.
@export var projectile_cooldown:float
@export_subgroup("Exploding")
##Size of the explosion, which is a circle.
@export var explosion_radius:int
##Amount of damage done by the explosion.
@export var explosion_damage:float
##Time after the explosion being triggered that it will wait to explode, in seconds.
@export var time_to_explode:float
##Distance from the player that it will explode itself. Set to -1 for it to not explode itself.
@export var explosion_distance:int
##Sprite when about to explode (eg while dying).
@export var exploding_sprite:Texture2D
##Sprite of the explosion created.
@export var explosion_sprite:Texture2D
@export_subgroup("Charging")
##Damage done upon colliding with the player during a charge.
@export var charge_damage:float
##Speed during a charge.
@export var charge_speed:int
##Time after initiating a charge that they start moving.
@export var chargeup_time:float
##Time spent after ending a charge where the enemy is "stuck".
@export var charge_stun_time:float
##Time after leaving the "stuck" state after ending a charge, where the enemy can charge again.
@export var charge_cooldown:float
