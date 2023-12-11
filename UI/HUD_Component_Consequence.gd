extends Control

@export var consequence_texture: Texture2D
@export var consequence: Consequence

@onready var texture_rect = $TextureRect

var color_red: Color = Color("D32F2F")
var color_green: Color = Color("3CD32F")

func _ready():
	texture_rect.texture = consequence_texture
	if consequence.amount > 0:
		texture_rect.modulate = color_green
	else:
		texture_rect.modulate = color_red
