extends Resource
class_name Condition

@export_group("Data")
##Tags of this condition. eg a condition with the tag "wet" will double lightning damage
@export var tags:Array[StringName]
##UNIQUE name for this condition, used for checking for this specific condition, and removing particles
@export var unique_condition_name:StringName

@export_group("Visuals")
##how much a stack of this condition will change the colour, if at all. This colour is added to modulate
@export var colour_shift:Color = Color(0, 0, 0, 0)

@export var applied_particles:ParticleEmitterSettings

func run_condition(body:PhysicsBody2D, delta:float):
	pass

func on_apply(body:PhysicsBody2D):
	if applied_particles != null:
		var condition_particles:GPUParticles2D = applied_particles.get_new_particle_emitter()
		body.add_child(condition_particles)
		condition_particles.add_to_group(unique_condition_name)
		condition_particles.global_position = body.global_position
	
	body.modulate += colour_shift
	additional_on_apply(body)
	
func additional_on_apply(body:PhysicsBody2D):
	pass

func on_remove(body:PhysicsBody2D):
	if applied_particles != null:
		for child_of_body in body.get_children():
			if child_of_body.is_in_group(unique_condition_name):
				#don't use queue_free because then if the condition is removed twice in the same frame
				#eg timer ends and a damage type removes it
				#then the same particle emitter can be removed twice, meaning some are never destroyed
				child_of_body.free()
				break
	
	body.modulate -= colour_shift
	additional_on_remove(body)

func additional_on_remove(body:PhysicsBody2D):
	pass
