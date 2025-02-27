extends CharacterBody2D
var is_sprinting:bool = false


func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	is_sprinting = update_sprinting_status()
	velocity = set_wizard_velocity()
	
	move_and_slide()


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
