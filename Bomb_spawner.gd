extends Node2D
var BombScene = preload("res://Controllables/bomb_enemy.tscn")
@onready var player = $"../Player"


func _on_bomb_timer_timeout():
	var Bombenemy = BombScene.instantiate()
	var spawn_position = Vector2()
	
	while true:
		spawn_position = Vector2( randi_range(0 , 1280), randi_range(0 , 720))
		if spawn_position.distance_to(player.global_position) > 350:
			break
	Bombenemy.speed = randf_range(0.8 , 1.3)
	Bombenemy.global_position = spawn_position
	add_child(Bombenemy)
