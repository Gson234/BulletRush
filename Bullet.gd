extends CharacterBody2D

var direction = Vector2()  # takes direction from the joystick in player scene
const speed = 16
@onready var player = get_parent().get_parent().get_node("Player")


func _physics_process(_delta):
	global_position += direction * speed   #moves in that specific direction it was fired from

func _on_despawn_timeout():
	queue_free()

func _on_area_2d_body_entered(body):
	if body.is_in_group("enemy"):
		body.queue_free()
		get_tree().get_first_node_in_group("camera").add_trauma(0.4)
		print(get_tree().get_first_node_in_group("camera").add_trauma)
	elif body.is_in_group("Bomb"):
		body.health -= 1
		print(body.health)
		if body.health < 1:
			get_tree().get_first_node_in_group("camera").add_trauma(randf_range(0.6,0.7))
			body.queue_free()
	queue_free()
