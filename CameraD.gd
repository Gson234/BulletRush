extends Camera2D
@onready var player = $".."

func _physics_process(delta):
	$".".offset = lerp(offset,player.Direction * 10 * delta ,0.1)
