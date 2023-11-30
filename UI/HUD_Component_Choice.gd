extends Control

signal choice(Choice)

@export var description: String
@export var choice_resource: Choice

@onready var panel = $Panel
@onready var label = $Panel/Label

func _ready():
	custom_minimum_size = panel.size
	if (description != ""):
		label.text = description
	else:
		description = label.text

func _on_button_pressed():
	emit_signal("choice", choice_resource)
