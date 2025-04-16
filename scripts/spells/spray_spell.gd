extends "res://scripts/spells/beam_spell.gd"

const CANVAS_GROUP_SHADER = preload("uid://cuyuu35svkws4")
var particle_emitter_group:CanvasGroup = CanvasGroup.new()

func _init() -> void:
	add_child(particle_emitter_group)
	particle_emitter_group.fit_margin = 150
	particle_emitter_group.material = CANVAS_GROUP_SHADER

func create_particle_emitter(particle_emitter_settings:ParticleEmitterSettings, change_direction:bool=false, new_direction:Vector3=Vector3(0, 0, 0)) -> GPUParticles2D:
	var new_particle_emitter:GPUParticles2D = particle_emitter_settings.get_new_particle_emitter()
	if change_direction:
		new_particle_emitter.process_material.direction = new_direction
	particle_emitter_group.add_child(new_particle_emitter)
	return new_particle_emitter
	
func create_temporary_particle_emitter(particle_emitter_settings:ParticleEmitterSettings, time_till_destroy:float, change_direction:bool=false, new_direction:Vector3=Vector3(0, 0, 0)) -> void:
	var new_particle_emitter:GPUParticles2D = create_particle_emitter(particle_emitter_settings, change_direction, new_direction)
	await get_tree().create_timer(time_till_destroy).timeout
	new_particle_emitter.emitting = false
	await get_tree().create_timer(particle_emitter_settings["lifetime"]).timeout
	new_particle_emitter.queue_free()
