extends Control

@export var texture: Texture2D
@export var slider_value: float

@onready var texture_rect = $TextureRect
@onready var h_slider = $HSlider
@onready var label = $Label

func _ready():
	texture_rect.texture = texture
	h_slider.value = slider_value
	label.text = str(slider_value)
	h_slider.hide()
	label.hide()

func update_indicator(amount):
	h_slider.value = amount
	label.text = str(amount)

func show_number():
	h_slider.hide()
	label.show()
	
func show_range():
	h_slider.show()
	label.hide()
