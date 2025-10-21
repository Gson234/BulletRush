extends CharacterBody2D

var particle_scene = preload("res://Objects/particle_enemy.tscn")

@onready var player = get_parent().get_parent().get_node("Player")



var speed

func _physics_process(delta):
	var target_position = (player.global_position - position).normalized()
	global_position += target_position * speed
	var target_rotation = player.Direction.angle()
	await get_tree().create_timer(0.3).timeout
	rotation = lerp_angle(rotation,target_rotation,0.009)
	
func kill():
	$AnimationPlayer.play("hit_flash")
	AddParticle()
	queue_free()
	get_tree().get_first_node_in_group("camera").Trigger_shake(randf_range(11.0,15.0),10.0)
	
func AddParticle():
	var particle = particle_scene.instantiate()
	particle.position = position
	particle.emitting = true
	particle.Destroy()
	get_parent().get_parent().get_node("ParticleHolder").add_child(particle)
