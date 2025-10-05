extends CharacterBody2D
var direction = Vector2()
const speed = 15

func _physics_process(_delta):
	global_position += direction * speed
