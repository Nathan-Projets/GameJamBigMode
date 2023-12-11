extends CanvasLayer

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_play_button_pressed():
	Load.load_scene(self, "res://Scenes/world.tscn")

func _on_settings_button_pressed():
	pass # Replace with function body.

func _on_exit_button_pressed():
	get_tree().root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)
	get_tree().quit()
