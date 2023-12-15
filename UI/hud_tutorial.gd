extends CanvasLayer

var is_first_time: bool = false

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	is_first_time = Save.data.firstgame

func _on_cancel_button_pressed():
	quit()

func quit() -> void:
	queue_free()
	if is_first_time:
		StateGame.RESUME.emit()
	else:
		StateGame.PAUSE.emit()
