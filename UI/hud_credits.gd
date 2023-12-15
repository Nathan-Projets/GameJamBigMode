extends CanvasLayer

func _on_cancel_button_pressed():
	quit()

func quit() -> void:
	queue_free()


func _on_button_pressed(extra_arg_0):
	OS.shell_open(extra_arg_0)
