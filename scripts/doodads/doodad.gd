extends StaticBody2D
class_name Doodad

@export var doodad_stats:DoodadStats
var state:String = "static"
var velocity:Vector2 = Vector2(0, 0)
var being_destroyed:bool = false

func _ready() -> void:
	setup()

func setup():
	doodad_stats = doodad_stats.duplicate()
	$Sprite2D.texture = doodad_stats.sprite
	$CollisionShape2D.shape.radius = doodad_stats.hitbox_radius
	

func _physics_process(delta: float) -> void:
	if state == "knocked":
		knocked_state(delta)
		
func knocked_state(delta):
	const DECAY_AMOUNT:int = 50
	var collision:KinematicCollision2D
	velocity = decay_current_velocity(velocity, delta, DECAY_AMOUNT)
	#the move_and_collide in this if statement makes them move
	collision = move_and_collide(velocity * delta)
	#if it doesn't collide then move_and_collide returns null, so it stops if it hits something
	if velocity.length() < 5:
		leave_knocked()
	if  collision != null:
		if collision.get_collider() is Enemy:
			collision.get_collider().knock(velocity)
			collision.get_collider().take_damage(velocity.length() / 2, &"Physical")
		leave_knocked()
		take_damage(velocity.length() / 2, &"Physical")
		
func decay_current_velocity(start_velocity:Vector2, delta:float, decay_amount:int):
	return start_velocity - Vector2(decay_amount, 0).rotated(start_velocity.angle()) * delta
	
func leave_knocked():
	set_state("static")
	set_collision_mask_value(2, false)
	velocity = Vector2(0, 0) 
	
func set_state(new_state):
	state = new_state
	
func knock(impact:Vector2, from_projectile:bool=true):
	print("AA")
	print(not (doodad_stats.immovable_by_projectile and from_projectile))
	if not (doodad_stats.immovable_by_projectile and from_projectile):
		print(impact.length() * doodad_stats.knockback_multiplier > 5)
		if impact.length() * doodad_stats.knockback_multiplier > 5:
			if state == "knocked":
				velocity = velocity + (impact * doodad_stats.knockback_multiplier)
			else:
				set_collision_mask_value(2, true)
				set_state("knocked")
				velocity = impact * doodad_stats.knockback_multiplier
			
func take_damage(damage:float, damage_type:StringName):
	if doodad_stats.health != 0:
		doodad_stats.health -= damage
		if doodad_stats.health <= 0:
			if not being_destroyed:
				prepare_to_destroy_self()
			
func get_hitbox_radius():
	return doodad_stats.hitbox_radius
			
			
func get_visuals_holder_node():
	return get_tree().get_nodes_in_group(&"Visual Holder")[0]
func prepare_to_destroy_self():
	destroy_self()
	
func destroy_self():
	queue_free()
