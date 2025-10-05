extends Node2D
var enemy_scene = preload("res://Controllables/enemy.tscn")
@onready var player = $"../Player"



func _on_timer_timeout():
	var enemy = enemy_scene.instantiate()
	var spawn_position = Vector2()
	
	while true:
		spawn_position = Vector2( randi_range(0 , 1152), randi_range(0 , 648))
		if spawn_position.distance_to(player.global_position) > 200:
			break
	enemy.global_position = spawn_position
	add_child(enemy)
