extends "res://scripts/projectile_scripts/basic_bolt.gd"

func on_hit_effect(body):
	const EXPLOSION_RADIUS = 40
	const EXPLOSION_DAMAGE = 10
	var enemies_in_radius:Array[Node] = get_enemies_in_radius(EXPLOSION_RADIUS)
	for enemy in enemies_in_radius:
		enemy.take_damage(10, &"Fire")
		
	
func get_enemies_in_radius(radius) -> Array[Node]:
	var enemies_in_radius:Array[Node] = []
	for body in get_tree().get_nodes_in_group(&"Enemy"):
		#finds enemies that would have overlapping hitboxes with the explosion radius
		#use this instead of creating a collision shape because it's more efficient
		#and also mainly because I couldn't find a way to update an area2d to get overlapping bodies on the same frame
		#uses the length of the vector between the two points compared to the total of the two radiuses added together to see if they overlap
		if Vector2(body.global_position - global_position).length_squared() < ((radius + body.enemy_stats.hitbox_radius) ** 2):
			enemies_in_radius.append(body)
	return enemies_in_radius
