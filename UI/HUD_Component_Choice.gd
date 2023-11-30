extends Control

signal choice(String)

@export var choice_text: String

@onready var panel = $Panel
@onready var label = $Panel/Label

func _ready():
	if (choice_text != ""):
		label.text = choice_text
	else:
		choice_text = label.text
	custom_minimum_size = panel.size


func _on_button_pressed():
	emit_signal("choice", choice_text)
