extends Area2D

var start_y
var time = 0.0
var original_scale = Vector2(2, 2)

func _ready():
	start_y = position.y
	scale = original_scale

func _process(delta):
	time += delta

	# Floating
	position.y = start_y + sin(time * 3) * 5

	# Rotation
	rotation += delta * 1.5

	# Pulsing: scale 2 to 3
	var pulse = 1.0 * (0.5 + 0.5 * sin(time * 4))
	scale = original_scale + Vector2.ONE * pulse

func collect():
	var tween = create_tween()

	tween.tween_property(self, "scale", Vector2(4, 4), 0.08)
	tween.parallel().tween_property(self, "modulate", Color.WHITE, 0.08)
	tween.tween_property(self, "scale", Vector2.ZERO, 0.12)

	tween.tween_callback(queue_free)
