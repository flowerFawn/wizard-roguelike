extends CharacterBody2D
class_name Wizard

var state:String = "normal"
var is_sprinting:bool = false
var dead:bool = false
var current_hp:float
var max_hp:float = 100
var current_tile_terrain:StringName
var current_mana:float
var max_mana:float = 100
var mana_gain:int = 10
	
	
func _ready() -> void:
	setup()



func _physics_process(delta: float) -> void:
	current_tile_effects(delta)
	run_current_conditions(delta)
	if state == "normal":
		normal_state(delta)


#region SETUP

func setup():
	current_hp = max_hp
	current_mana = max_mana
	set_spells_from_wizardinfo()
	$TilemapDetection.connect(&"body_shape_entered", update_current_tile)

#endregion


#region STATE FUNCTIONS
func normal_state(delta):
	regain_mana(delta)
	is_sprinting = update_sprinting_status()
	velocity = set_wizard_velocity()
	move_and_slide()

#endregion


#region MOVEMENT
func set_wizard_velocity():
	var direction:Vector2
	var speed:float
	speed = set_wizard_speed()
	direction = Vector2(Input.get_axis("Move Left", "Move Right"), Input.get_axis("Move Up", "Move Down"))
	return Vector2(speed, speed) * direction.normalized()


func set_wizard_speed():
	const SPRINT_SPEED = 150
	const BASE_SPEED = 100
	if is_sprinting:
		return SPRINT_SPEED
	else:
		return BASE_SPEED


func update_sprinting_status():
	if Input.is_action_pressed("Sprint"):
		return true
	else:
		return false
#endregion

		
#region SPELLS
func change_spell_slot(new_spell: Spell, slot:int):
	var slot_str = str(slot)
	var spell_slot_node = $Spells.get_node_or_null("Spell%s" % slot_str)
	if spell_slot_node != null:
		spell_slot_node.change_spell(new_spell)
		WizardInfo.equipped_spells[slot - 1] = new_spell


func set_spells_from_wizardinfo():
	for i in range(5):
		change_spell_slot(WizardInfo.equipped_spells[i], i + 1)
#endregion

	
#region HEALTH
func take_damage(damage:float, damage_type:StringName):
	current_hp -= damage
	print(current_hp)
	if current_hp <= 0:
		die()
		
func die():
	dead = true
	visible = false
	velocity = Vector2(0, 0)
	set_collision_layer_value(4, false)
#endregion
	
	
#region TILE DETECTION

func current_tile_effects(delta):
	##Standard terrain is &"Normal"
	match current_tile_terrain:
		&"Burns":
			apply_condition(&"Burning", true, 1)
		#TODO: needs to be affected by &"Pit"

func update_current_tile(tile_rid:RID, tilemap:Node2D, _body_shape_index:int, _local_shape_index:int):
	var tile_coords:Vector2i = tilemap.get_coords_for_body_rid(tile_rid)
	var tile_data:TileData = tilemap.get_cell_tile_data(tile_coords)
	current_tile_terrain = tile_data.get_custom_data("Terrain")


#endregion
	
	
#region CONDITIONS

func apply_condition(condition:StringName, timed_condition:bool, time:float=0):
	add_to_group(condition)
	if timed_condition:
		var condition_timer:Timer
		if does_condition_already_have_timer(condition):
			condition_timer = get_existing_condition_timer(condition)
			if time > condition_timer.time_left:
				condition_timer.start(time)
		else:
			condition_timer = create_condition_timer(condition)
			condition_timer.start(time)
			await condition_timer.timeout
			remove_condition(condition)
		
func create_condition_timer(condition_name:String):
	var condition_timer:Timer = Timer.new()
	condition_timer.name = condition_name + "Timer"
	add_child(condition_timer)
	return condition_timer

func does_condition_already_have_timer(condition_name:String):
	if get_node_or_null(condition_name + "Timer") != null:
		return true
	else:
		return false
		
func get_existing_condition_timer(condition_name) -> Timer:
	return get_node_or_null(condition_name + "Timer")
	
func get_all_existing_condition_timers() -> Array[Timer]:
	var condition_timers:Array[Timer] = []
	for condition in get_groups():
		if get_existing_condition_timer(condition) != null:
			condition_timers.append(get_existing_condition_timer(condition))
	return condition_timers
		
	
func remove_condition(condition:StringName):
	remove_from_group(condition)
	get_existing_condition_timer(condition).queue_free()

#endregion
	
	
	
#region CONDITION EFFECTS

func run_current_conditions(delta:float):
	if is_in_group(&"Burning"):
		const FIRE_DPS = 10
		take_damage(FIRE_DPS * delta, &"Fire")


#endregion
	
	
#region GETTERS
func get_hitbox_radius():
	return $CollisionShape2D.shape.radius
#endregion


#region MANA

func regain_mana(delta):
	if $ManaWaitTime.time_left == 0 and current_mana < max_mana:
		current_mana += mana_gain * delta
		current_mana = clamp(current_mana, 0, max_mana)
		print(current_mana)

func spend_mana(mana_spent:float, start_mana_wait:bool=true):
	const MANA_WAIT_TIME:float = 0.5
	current_mana -= mana_spent
	if current_mana < 0:
		current_mana = 0
	if start_mana_wait:
		$ManaWaitTime.start(MANA_WAIT_TIME)
		
		
#endregion


#region GUI


#endregion
