extends Control

func _ready():
	$AnimationPlayer.play("RESET")

func _input(event):
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE or event.keycode == KEY_BACK and  get_tree().paused == false:
			pause()
		elif event.keycode == KEY_ESCAPE or event.keycode == KEY_BACK and  get_tree().paused == true:
			resume()

func _process(delta):
	Esc()

func resume():
	get_tree().paused = false
	$AnimationPlayer.play_backwards("blur")
	
func pause():
	get_tree().paused = true
	$AnimationPlayer.play("blur")
	
func Esc():
	if Input.is_action_pressed("escape") and get_tree().paused == false:
		pause()

func _on_resume_pressed():
	resume()

func _on_restart_pressed():
	get_tree().reload_current_scene()

func _on_quit_pressed():
	get_tree().quit()
