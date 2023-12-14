extends Control

@export var description_text: String

@onready var description_container = $Title/Description
@onready var description_label = $Title/Description/VBoxContainer/Label
@onready var v_box_container = $Title/Description/VBoxContainer

func _ready():
	change_warning(description_text)
	# this line is because the size is not calculated right
	_update_container()

func change_warning(warning: String):
	description_label.text = warning
	
func _update_container():
	if description_container != null and v_box_container != null:
		description_container.size.y = v_box_container.size.y + 38 * 2

func _on_v_box_container_resized():
	_update_container()
