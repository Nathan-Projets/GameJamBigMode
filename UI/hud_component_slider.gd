extends Control

signal value_changed(float)

@export var size_x: float = 400.0
@export var size_y: float = 30.0

@export var min_value: float = 0.0
@export var max_value: float = 100.0
@export var step_value: float = 1.0
@export var value: float = 0.0

@onready var background = $Background
@onready var slider = $Background/MarginContainer/Slider
@onready var slider_container = $Background/MarginContainer
@onready var margin = slider_container["theme_override_constants/margin_left"]

var initial_size_x: float = 0.0

var tween: Tween

func _ready():
	background.size.x = size_x
	background.size.y = size_y
	initial_size_x = size_x - 2.0 * margin
	await get_tree().create_timer(0.01).timeout
	update_slider(value)

func update_slider(value_p: float):
	value = clamp(value_p, min_value, max_value)
	slider.size.x = value / max_value * initial_size_x
	emit_signal("value_changed", value)

func _on_slider_gui_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			var position_relative_x = event.position.x - margin
			var percentage_relative = position_relative_x / initial_size_x
			update_slider(percentage_relative * max_value)
