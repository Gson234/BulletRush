extends CharacterBody2D
@onready var player = get_parent().get_parent().get_node("Player")


var speed = 1.8

func _physics_process(delta):
	var target_position = (player.global_position - position).normalized()
	global_position += target_position * speed
