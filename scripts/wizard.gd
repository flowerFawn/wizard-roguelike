extends CharacterBody2D
class_name Wizard

var state:String = "normal"
var previous_state:String
var is_sprinting:bool = false
var dead:bool = false
var current_hp:float
var max_hp:float = 100
var current_tile_terrain:StringName
var current_mana:float
var max_mana:float = 100
var mana_gain:int = 10
var last_safe_position:Vector2 = Vector2(0, 0)
	
func _ready() -> void:
	setup()



func _physics_process(delta: float) -> void:
	if state == "normal":
		normal_state(delta)



#region SETUP

func setup():
	current_hp = max_hp
	current_mana = max_mana
	set_spells_from_wizardinfo()
	$TilemapDetection.connect(&"body_shape_entered", update_current_tile)
	setup_gui()

#endregion


#region STATE FUNCTIONS

func run_conditions_and_tile(delta):
	current_tile_effects(delta)
	run_current_conditions(delta)
	
func normal_state(delta):
	run_conditions_and_tile(delta)
	regain_mana(delta)
	is_sprinting = update_sprinting_status()
	velocity = set_wizard_velocity()
	move_and_slide()
	
	
#endregion

#region STATE CHANGES

func set_state(new_state):
	previous_state = state
	state = new_state
	match new_state:
		"normal":
			pass

#endregion


#region MOVEMENT
func set_wizard_velocity():
	var direction:Vector2
	var speed:float
	speed = set_wizard_speed()
	direction = Vector2(Input.get_axis("Move Left", "Move Right"), Input.get_axis("Move Up", "Move Down"))
	if direction.x == 1:
		$WizardSprite.flip_h = false
	if direction.x == -1:
		$WizardSprite.flip_h = true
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
		
func teleport_to(to:Vector2):
	global_position = to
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
	update_selected_spell_slots()
#endregion

	
#region HEALTH
func take_damage(damage:float, damage_type:DamageType, can_be_lethal:bool=true):
	current_hp -= damage
	print(current_hp)
	if current_hp <= 0 and can_be_lethal:
		die()
	if current_hp <= 0 and not can_be_lethal:
		current_hp = 1.0
	update_gui_bars("health")
		
func die():
	dead = true
	visible = false
	velocity = Vector2(0, 0)
	set_collision_layer_value(4, false)
	
func fall_to_pit():
	var fall_tweener:Tween = create_tween()
	const DISTANCE_FROM_DANGER_VECTOR:Vector2 = Vector2(30, 0)
	set_state("stuck")
	fall_tweener.tween_property(self, "scale", Vector2(0, 0), 1)
	await  fall_tweener.finished
	take_damage(max_hp / 4, LoadedResources.DAMAGE_TYPES_DICT["Physical"], false)
	scale = Vector2(1, 1)
	set_state(previous_state)
	current_tile_terrain = &"Normal"
	teleport_to(last_safe_position + DISTANCE_FROM_DANGER_VECTOR.rotated(global_position.angle_to_point(last_safe_position)))
#endregion
	
	
#region TILE DETECTION

func current_tile_effects(delta):
	##Standard terrain is &"Normal"
	match current_tile_terrain:
		&"Normal":
			last_safe_position = global_position
		&"Burns":
			apply_condition(&"Burning", true, 1)
		&"Pit":
			fall_to_pit()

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
	pass
	#TODO: add conditions to also affect the player
	#if is_in_group(&"Burning"):
		#const FIRE_DPS = 10
		#take_damage(FIRE_DPS * delta, &"Fire")


#endregion
	
	
#region GETTERS
func get_hitbox_radius():
	return $CollisionShape2D.shape.radius
	
func get_wizard_gui_canvas_node() -> CanvasLayer:
	return get_tree().get_nodes_in_group("Wizard Gui")[0]
#endregion


#region MANA

func regain_mana(delta):
	if $ManaWaitTime.time_left == 0 and current_mana < max_mana:
		current_mana += mana_gain * delta
		current_mana = clamp(current_mana, 0, max_mana)
	update_gui_bars("mana")

func spend_mana(mana_spent:float, start_mana_wait:bool=true):
	const MANA_WAIT_TIME:float = 0.5
	current_mana -= mana_spent
	if current_mana < 0:
		current_mana = 0
	if start_mana_wait:
		$ManaWaitTime.start(MANA_WAIT_TIME)
	update_gui_bars("mana")
		
		
#endregion


#region GUI

func setup_gui():
	var gui_node:CanvasLayer = get_wizard_gui_canvas_node()
	gui_node.get_node("%HealthBar").max_value = max_hp
	gui_node.get_node("%HealthBar").max_value = max_mana
	update_gui_bars()

func update_gui_bars(bar:String="all"):
	var gui_node:CanvasLayer = get_wizard_gui_canvas_node()
	match bar:
		"all":
			create_tween().tween_property(gui_node.get_node("%ManaBar"), "value", current_mana, 0.1)
			create_tween().tween_property(gui_node.get_node("%HealthBar"), "value", current_hp, 0.1)
		"health":
			create_tween().tween_property(gui_node.get_node("%HealthBar"), "value", current_hp, 0.1)
		"mana":
			create_tween().tween_property(gui_node.get_node("%ManaBar"), "value", current_mana, 0.1)
	#gui_node.get_node("HealthBar").value = current_hp
	#gui_node.get_node("ManaBar").value = current_mana
	
func update_selected_spell_slots():
	const TOTAL_SPELL_SLOTS:int = 5
	var spell_slots_node:HBoxContainer = get_wizard_gui_canvas_node().get_node("%SpellSlots")
	var equipped_spells = WizardInfo.equipped_spells
	var spell_slot_icon:TextureProgressBar
	for i in range(TOTAL_SPELL_SLOTS):
		spell_slot_icon = spell_slots_node.get_child(i).get_node("SpellIcon")
		spell_slot_icon.texture_under = equipped_spells[i].icon
		spell_slot_icon.texture_progress = equipped_spells[i].icon


#endregion
