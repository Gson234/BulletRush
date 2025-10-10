extends Camera2D
@onready var player = $".."

@export var ShakeFade : float 

var _shake_strength = 0.0

func Trigger_shake(ShakeValue, FadeValue):
	_shake_strength = ShakeValue
	ShakeFade = FadeValue
	
func _physics_process(delta):
	$".".offset = lerp(offset,player.Direction * 10 * delta ,0.1)
	
	if _shake_strength > 0:
		_shake_strength = lerp(_shake_strength,0.0,ShakeFade * delta)
		offset = Vector2(randf_range(-_shake_strength,_shake_strength),randf_range(-_shake_strength,_shake_strength))

