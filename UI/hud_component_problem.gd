extends Control

@export var description_text: String

@onready var description_container = $Title/Description
@onready var description_label = $Title/Description/VBoxContainer/Label
@onready var v_box_container = $Title/Description/VBoxContainer

func _ready():
	description_label.text = description_text
	# this line is because the size is not calculated right
	await get_tree().create_timer(0.2).timeout
	_update_container()

func change_warning(warning: String):
	description_label.text = warning
	_update_container()

func _update_container():
	description_container.size.y = v_box_container.size.y + 38 * 2
