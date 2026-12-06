extends Area2D

var start_y
var time = 0.0
var original_scale = Vector2(0.2, 0.2)

func _ready():
	start_y = position.y
	scale = original_scale

func _process(delta):
	time += delta

	# Gentle floating
	position.y = start_y + sin(time * 3) * 5

	# Gentle pulsing
	var pulse = 0.02 * (0.5 + 0.5 * sin(time * 4))
	scale = original_scale + Vector2.ONE * pulse

	$HealthPowerUp.modulate = Color(1.2, 1.2, 1.2, 1)


func collect():
	var tween = create_tween()

	# Green flash and pop
	tween.tween_property(self, "scale", Vector2(0.3, 0.3), 0.1)
	tween.parallel().tween_property(
		$HealthPowerUp,
		"modulate",
		Color(0.5, 2.0, 0.5, 1),
		0.1
	)

	# Shrink away
	tween.tween_property(self, "scale", Vector2.ZERO, 0.15)
	tween.tween_callback(queue_free)
