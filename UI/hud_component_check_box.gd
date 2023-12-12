extends Control

signal toggled(bool)

@export var button_pressed: bool = false

@onready var box_checked = $Panel/ColorRect

func _ready():
	update_hud()

func _on_button_pressed():
	button_pressed = !button_pressed
	update_hud()
	emit_signal("toggled", button_pressed)

func update_hud():
	if button_pressed:
		box_checked.show()
	else:
		box_checked.hide()
