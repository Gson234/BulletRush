extends CharacterBody2D

var direction = Vector2()

# Movement
const max_speed = 700.0
const starting_speed = 450.0
const acceleration = 1800.0

var current_speed = 0.0
var time = 0.0
var has_hit = false

var original_scale = Vector2.ONE

var curve_strength = 12.0
var curve_speed = 5.0

@onready var player = get_parent().get_parent().get_node("Player")
@onready var audio_stream_player_2d = $AudioStreamPlayer2D


func _ready():
	original_scale = scale
	current_speed = starting_speed

	audio_stream_player_2d.pitch_scale = randf_range(0.9, 1.12)

	rotation += randf_range(-0.015, 0.015)


func _physics_process(delta):
	if has_hit:
		return

	time += delta

	current_speed = move_toward(
		current_speed,
		max_speed,
		acceleration * delta
	)

	var forward = direction.normalized()
	var sideways = forward.rotated(PI / 2)

	var curve = sin(time * curve_speed) * curve_strength

	global_position += (
		forward * current_speed +
		sideways * curve
	) * delta

	# Subtle pulse
	var pulse = 1.0 + sin(time * 18.0) * 0.025
	scale = original_scale * pulse


func PlayShootingSoung():
	audio_stream_player_2d.play()


func _on_despawn_timeout():
	queue_free()


func _on_area_2d_body_entered(body):
	if has_hit:
		return

	if body.is_in_group("enemy"):
		body.kill()

	elif body.is_in_group("Bomb"):
		body.health -= 1

		if body.health >= 1:
			body.Hit_Flash()

		if body.health < 1:
			body.kill_Bomb()

	else:
		return

	has_hit = true
	Impact_Effect()


func Impact_Effect():
	var tween = create_tween()

	tween.tween_property(
		self,
		"scale",
		original_scale * 1.08,
		0.04
	)

	tween.parallel().tween_property(
		self,
		"modulate:a",
		0.0,
		0.09
	)

	tween.tween_callback(queue_free)
