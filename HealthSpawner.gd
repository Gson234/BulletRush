extends Node2D

var HealthPUScene = preload("res://Objects/HealthPU.tscn")

@onready var m_1 = $"Health Markers/M1"
@onready var m_2 = $"Health Markers/M2"
@onready var m_3 = $"Health Markers/M3"
@onready var m_5 = $"Health Markers/M5"
@onready var m_4 = $"Health Markers/M4"
@onready var m_6 = $"Health Markers/M6"
@onready var m_7 = $"Health Markers/M7"

@onready var player = $"../Player"
var GeneratedHealth = 0
var SpawnPositionsMarker
var LastPostion : Vector2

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

func _on_health_timer_timeout():
	var HPU = HealthPUScene.instantiate()  #HPU HealthPowerUp
	var SpawnPosition
	if GeneratedHealth > 1:
		return
	else:
		while true:
			SpawnPosition = SpawnPositionsMarker[randi_range(0,6)]
			if SpawnPosition.distance_to(player.global_position) > 400 and SpawnPosition != LastPostion:
				LastPostion = SpawnPosition
				GeneratedHealth += 1
				break
	HPU.global_position = SpawnPosition
	add_child(HPU)

