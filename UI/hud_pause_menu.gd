extends CanvasLayer


func _ready():
	StateGame.PAUSE.connect(show_hud)
	StateGame.RESUME.connect(hide_hud)
	hide()

func show_hud():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	show()

func hide_hud():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	hide()

func _on_resume_button_pressed():
	StateGame.RESUME.emit()
	hide()


func _on_restart_button_pressed():
	StateGame.RESUME.emit()
	StateGame.RESTART.emit()
	hide()


func _on_settings_button_pressed():
	StateGame.SETTINGS.emit()
	hide()

func _on_main_menu_button_pressed():
	var game_instance = get_tree().get_nodes_in_group("game_instance")[0]
	Load.load_scene(game_instance, "res://UI/HUD_Main_menu.tscn")
	StateGame.RESUME.emit()

func _on_tutorial_button_pressed():
	StateGame.TUTORIAL.emit()
	hide()
