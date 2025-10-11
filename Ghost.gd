extends Sprite2D

func _ready():
	ghosting()
	
	
func Set_Property(pos,scal,rota):
	position = pos
	scale = scal
	rotation = rota
	
func ghosting():
	var tween_fade = get_tree().create_tween()
	tween_fade.tween_property(self,"self_modulate",Color(1, 1, 1, 0),0.3)
	await tween_fade.finished
	queue_free()
