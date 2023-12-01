extends Control

@export var texture: Texture2D
@export var slider_value: float

@onready var texture_rect = $TextureRect
@onready var h_slider = $HSlider

func _ready():
	texture_rect.texture = texture
	h_slider.value = slider_value

func update_indicator(amount):
	h_slider.value = amount
