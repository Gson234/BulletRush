extends Node2D

var CheckPointScene = preload("res://Objects/check_point.tscn")

@onready var player = $"../Player"
var GeneratedCheckPoints = 0




func _on_timer_timeout():
	var CheckPoint = CheckPointScene.instantiate()
	var CheckPointPosition = Vector2()
	if GeneratedCheckPoints > 2:
		return
	else:
		while true:
			CheckPointPosition = Vector2( randi_range(50 , 1100), randi_range(50 , 620))
			if CheckPointPosition.distance_to(player.global_position) > 400:
				GeneratedCheckPoints += 1
				break
	CheckPoint.global_position = CheckPointPosition
	add_child(CheckPoint)
	print(GeneratedCheckPoints)
