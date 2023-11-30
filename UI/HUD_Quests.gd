extends CanvasLayer

signal choice_decided(String)

@onready var h_box_container = $HBoxContainer


func _ready():
	pass


func _on_choice_clicked(choice: String):
	emit_signal("choice_decided", choice)
