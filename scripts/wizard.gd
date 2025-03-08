extends CharacterBody2D
class_name Wizard

var state:String = "normal"
var is_sprinting:bool = false
var dead:bool = false
var current_hp:int = 100
var max_hp:int = 100
	
	
	
func _ready() -> void:
	set_spells_from_wizardinfo()


func _physics_process(delta: float) -> void:
	if state == "normal":
		normal_state(delta)



#region STATE FUNCTIONS
func normal_state(_delta):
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
func take_damage(damage:int, damage_type:StringName):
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
	
	
#region GETTERS
func get_hitbox_radius():
	return $CollisionShape2D.shape.radius
#endregion
