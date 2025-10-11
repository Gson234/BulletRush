extends CharacterBody2D

var direction = Vector2()  # takes direction from the joystick in player scene
const speed = 16
@onready var player = get_parent().get_parent().get_node("Player")
@onready var audio_stream_player_2d = $AudioStreamPlayer2D


func _physics_process(_delta):
	global_position += direction * speed   #moves in that specific direction it was fired from

func PlayShootingSoung():
	audio_stream_player_2d.play()

func _on_despawn_timeout():
	queue_free()

func _on_area_2d_body_entered(body):
	if body.is_in_group("enemy"):
		body.kill()
	elif body.is_in_group("Bomb"):
		body.health -= 1
		if body.health >= 1:
			body.Hit_Flash()
		if body.health < 1:
			body.kill_Bomb()
			
	queue_free() #deletes the bullet
