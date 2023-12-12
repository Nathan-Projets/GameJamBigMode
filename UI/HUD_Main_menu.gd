extends CanvasLayer

var settings_component: PackedScene = preload("res://UI/hud_settings.tscn")
var settings

@onready var audio_stream_player = $AudioStreamPlayer

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	StateGame.SETTINGS.connect(setting)

func setting():
	settings = settings_component.instantiate()
	add_child(settings)

func _on_play_button_pressed():
	audio_stream_player.stop()
	StateGame.NEW_GAME.emit()
	Load.load_scene(self, "res://Scenes/world.tscn")

func _on_settings_button_pressed():
	StateGame.SETTINGS.emit()

func _on_exit_button_pressed():
	get_tree().root.propagate_notification(NOTIFICATION_WM_CLOSE_REQUEST)
	get_tree().quit()
