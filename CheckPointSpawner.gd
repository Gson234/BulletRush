extends Node2D

var CheckPointScene = preload("res://Objects/check_point.tscn")

@onready var m_1 = $"Checkpoint markers/M1"
@onready var m_2 = $"Checkpoint markers/M2"
@onready var m_3 = $"Checkpoint markers/M3"
@onready var m_4 = $"Checkpoint markers/M4"
@onready var m_5 = $"Checkpoint markers/M5"
@onready var m_6 = $"Checkpoint markers/M6"
@onready var m_7 = $"Checkpoint markers/M7"

@onready var player = $"../Player"

var GeneratedCheckPoints = 0
var LastPosition : Vector2
var SpawnPositionsMarker = []

func _ready():
	SpawnPositionsMarker = [
		m_1.global_position,
		m_2.global_position,
		m_3.global_position,
		m_4.global_position,
		m_5.global_position,
		m_6.global_position,
		m_7.global_position
	]

func _on_timer_timeout():
	var CheckPoint = CheckPointScene.instantiate()
	var SpawnPositions
	
	if GeneratedCheckPoints > 2:
		return
	else:
		while true:
			SpawnPositions = SpawnPositionsMarker[randi_range(0,6)]
			if SpawnPositions.distance_to(player.global_position) > 300 and LastPosition != SpawnPositions:
				LastPosition = SpawnPositions
				GeneratedCheckPoints += 1
				break
	CheckPoint.global_position = SpawnPositions
	add_child(CheckPoint)
