extends CharacterBody2D
var is_sprinting:bool = false


func _ready() -> void:
	pass



func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	var direction:Vector2
	var speed:float
	
	
	is_sprinting = update_sprinting_status()
	speed = set_speed()
	direction = Vector2(Input.get_axis("Move Left", "Move Right"), Input.get_axis("Move Up", "Move Down"))
	
	
	velocity = Vector2(speed, speed) * direction.normalized()
	move_and_slide()

func set_speed():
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
