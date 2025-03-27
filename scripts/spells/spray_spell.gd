extends "res://scripts/spells/beam_spell.gd"

const PARTICLE_EMITTER_SCENE:PackedScene = preload("uid://cjcb0s3mxusug")

func create_particle_emitter(texture:Texture2D, particle_emitter_settings:Dictionary[String, float], process_material:ParticleProcessMaterial, change_direction:bool=false, new_direction:Vector3=Vector3(0, 0, 0)) -> GPUParticles2D:
	var new_particle_emitter:GPUParticles2D = PARTICLE_EMITTER_SCENE.instantiate()
	new_particle_emitter.texture = texture
	new_particle_emitter.amount = particle_emitter_settings["amount"]
	new_particle_emitter.lifetime = particle_emitter_settings["lifetime"]
	new_particle_emitter.process_material = process_material
	if change_direction:
		new_particle_emitter.process_material.direction = new_direction
	add_child(new_particle_emitter)
	return new_particle_emitter
	
func create_temporary_particle_emitter(texture:Texture2D, particle_emitter_settings:Dictionary[String, float], process_material:ParticleProcessMaterial, time_till_destroy:float, change_direction:bool=false, new_direction:Vector3=Vector3(0, 0, 0)) -> void:
	var new_particle_emitter:GPUParticles2D = create_particle_emitter(texture, particle_emitter_settings, process_material, change_direction, new_direction)
	await get_tree().create_timer(time_till_destroy).timeout
	new_particle_emitter.emitting = false
	await get_tree().create_timer(particle_emitter_settings["lifetime"]).timeout
	new_particle_emitter.queue_free()
