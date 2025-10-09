extends CharacterBody2D
@onready var player = get_parent().get_parent().get_node("Player")
var health = 7

var speed

func _physics_process(delta):
	var target_position = (player.global_position - position).normalized()
	global_position += target_position * speed
	var target_rotation = player.Direction.angle()
	await get_tree().create_timer(0.3).timeout
	rotation = lerp_angle(rotation,target_rotation,0.009)
