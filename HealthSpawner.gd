extends Node2D

var HealthPUScene = preload("res://Objects/HealthPU.tscn")

@onready var player = $"../Player"
var GeneratedHealth = 0



func _on_health_timer_timeout():
	var HPU = HealthPUScene.instantiate()  #HPU HealthPowerUp
	var SpawnPosition = Vector2()
	if GeneratedHealth > 1:
		return
	else:
		while true:
			SpawnPosition = Vector2( randi_range(50 , 1100), randi_range(50 , 620))
			if SpawnPosition.distance_to(player.global_position) > 600:
				GeneratedHealth += 1
				break
	HPU.global_position = SpawnPosition
	add_child(HPU)

