extends Control

func _ready():
	$AnimationPlayer.play("RESET")

func _input(event):
	if event.is_action_pressed("escape"):
		if get_tree().paused:
			resume()
		else:
			pause()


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
	var scene_tree = get_tree()

	scene_tree.paused = false
	scene_tree.root.remove_child(self)
	queue_free()

	scene_tree.reload_current_scene()

func _on_quit_pressed():
	var scene_tree = get_tree()

	scene_tree.paused = false
	scene_tree.root.remove_child(self)
	queue_free()

	scene_tree.change_scene_to_file("res://Objects/main_menu.tscn")
