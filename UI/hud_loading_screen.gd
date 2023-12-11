extends CanvasLayer

@onready var label_loading = $MarginContainer/Panel/Label
@onready var label_percentage = $MarginContainer/Panel/LabelPercentage
@onready var progress_bar = $MarginContainer/Panel/MarginContainer/ProgressBar

@onready var label_loading_counter: int = 3

var tween : Tween

func update_loading(value: float):
	label_percentage.text = str(value, "%")
	tween = create_tween()
	tween.tween_property(progress_bar, "value", value, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)

func update_loading_label():
	var dots_string := ""
	for i in range(label_loading_counter):
		dots_string += "."
	label_loading.text = str("Loading", dots_string)

func _on_timer_timeout():
	if label_loading_counter + 1 > 3 :
		label_loading_counter = 0
	else:
		label_loading_counter += 1
	update_loading_label()
