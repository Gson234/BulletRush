extends Node
@onready var mu_1 = $Music/mu1
@onready var mu_2 = $Music/mu2
var MusicList :Array
var currentMusic

func _ready():
	PickMusic()

func PickMusic():
	MusicList = [mu_1,mu_2]
	currentMusic = MusicList[randi_range(0,1)]
	currentMusic.play()
