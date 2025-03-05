extends Node2D

#func _physics_process(delta: float) -> void:
	

func _physics_process(delta: float) -> void:
	const SPELL_SLOT_COUNT = 5
	#if Input.is_action_pressed("Spell 1"):
		#$Spell1.try_cast_equipped()
	#if Input.is_action_pressed("Spell 2"):
		#$Spell2.try_cast_equipped()
	#if Input.is_action_pressed("Spell 3"):
		#$Spell3.try_cast_equipped()
	#if Input.is_action_pressed("Spell 4"):
		#$Spell4.try_cast_equipped()
	#if Input.is_action_pressed("Spell 5"):
		#$Spell5.try_cast_equipped()
	for i in range(1, SPELL_SLOT_COUNT):
		if Input.is_action_pressed("Spell " + str(i)):
			get_node("Spell" + str(i)).try_cast_equipped()
	for i in range(1, SPELL_SLOT_COUNT):
		if Input.is_action_just_released("Spell " + str(i)):
			get_node("Spell" + str(i)).cast_key_released()
