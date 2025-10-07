extends Control


func StartGame():
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://game_scene.tscn")
func Settings():
	pass
	


func _on_play_pressed():
	StartGame()
	pass # Replace with function body.


func _on_settings_pressed():
	Settings()
	pass # Replace with function body.
