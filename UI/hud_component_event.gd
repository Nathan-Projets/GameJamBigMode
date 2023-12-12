extends Control

@export var name_event: String
@export var description_text: String

@onready var title_label = $Title/Label
@onready var description_container = $Title/Description
@onready var description_label = $Title/Description/VBoxContainer/Label
@onready var v_box_container = $Title/Description/VBoxContainer

var start_pos_y: float = -1000.0
var final_pos_y: float = 61.0

var tween: Tween

func _ready():
	title_label.text = name_event
	description_label.text = description_text
	# this line is because the size is not calculated right directly
	await get_tree().create_timer(0.01).timeout
	_update_container()
	position.y = start_pos_y
	animate_arrival_and_departure()

func animate_arrival_and_departure():
	tween = create_tween()
	tween.tween_property(self, "position:y", final_pos_y, 0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	await get_tree().create_timer(4.0).timeout
	tween = create_tween()
	tween.tween_property(self, "position:y", start_pos_y, 0.5).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	await get_tree().create_timer(0.5).timeout
	queue_free()

func change_warning(warning: String):
	description_label.text = warning
	_update_container()

func _update_container():
	description_container.size.y = v_box_container.size.y + 38 * 2
