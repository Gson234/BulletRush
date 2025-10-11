extends CharacterBody2D

var ParticleScene = preload("res://Objects/particle_bomb.tscn")

@onready var player = get_parent().get_parent().get_node("Player")
var health = 5

var speed

func _physics_process(delta):
	var target_position = (player.global_position - position).normalized()
	global_position += target_position * speed
	var target_rotation = player.Direction.angle()
	await get_tree().create_timer(0.3).timeout
	rotation = lerp_angle(rotation,target_rotation,0.009)
	
	
#Gets triggered when hit by a bullet
func kill_Bomb():
	AddParticle()
	get_tree().get_first_node_in_group("camera").Trigger_shake(randf_range(17.0,20.0),3.5.0)
	queue_free()
	
func AddParticle():
	var particle = ParticleScene.instantiate()
	particle.position = global_position
	particle.emitting = true
	particle.Destroy()
	get_parent().get_parent().get_node("ParticleHolder").add_child(particle)
	
func Hit_Flash():
	$AnimationPlayer.play("HitFlash")
