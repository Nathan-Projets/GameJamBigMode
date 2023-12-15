extends CanvasLayer

@onready var menu_container = $VBoxContainer/VBoxContainer
@onready var label = $VBoxContainer/Label

func _ready():
	hide()
	menu_container.hide()
	Messenger.GAME_OVER.connect(game_over)

# TODO: would be nice to have a little animation that push back the title when the menu is shown
func game_over(_reason: String):
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	show()
	await get_tree().create_timer(1).timeout
	menu_container.show()

func _on_restart_button_pressed():
	StateGame.RESTART.emit()
	StateGame.RESUME.emit()
	hide()

func _on_main_menu_button_pressed():
	var game_instance = get_tree().get_nodes_in_group("game_instance")[0]
	Load.load_scene(game_instance, "res://UI/HUD_Main_menu.tscn")
	StateGame.RESUME.emit()
