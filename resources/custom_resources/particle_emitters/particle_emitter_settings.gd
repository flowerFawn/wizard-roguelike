extends Resource
class_name ParticleEmitterSettings

@export var particle_process_material:ParticleProcessMaterial
@export var particle_texture:Texture2D
@export var amount:int = 8
@export var lifetime:float = 1
@export var local_coords:bool = false

func get_new_particle_emitter() -> GPUParticles2D:
	var new_particle_emitter:GPUParticles2D = GPUParticles2D.new()
	new_particle_emitter.process_material = particle_process_material
	new_particle_emitter.texture = particle_texture
	new_particle_emitter.amount = amount
	new_particle_emitter.lifetime = lifetime
	new_particle_emitter.local_coords = local_coords
	return new_particle_emitter
