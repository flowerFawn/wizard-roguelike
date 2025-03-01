extends TextureRect

var current_spell:Spell
@export var slot:int = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_spell = WizardInfo.equipped_spells[slot - 1]
	display_spell()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _drop_data(at_position: Vector2, data: Variant) -> void:
	var new_spell
	new_spell = data.spell
	data.change_spell(current_spell)
	change_spell(new_spell)
	
	
func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	return true

func change_spell(new_spell):
	current_spell = new_spell
	WizardInfo.equipped_spells[slot - 1] = new_spell
	display_spell()

func display_spell():
	$SpellIcon.texture = current_spell.icon
