extends Control

@export var indicator: Indicator

@onready var amount_label = $VBoxContainer/HBoxContainer/AmountLabel
@onready var indicator_label = $VBoxContainer/HBoxContainer/IndicatorLabel
@onready var texture_rect = $VBoxContainer/TextureRect

var tween : Tween

var color_red: Color = Color("D32F2F")
var color_green: Color = Color("3CD32F")
var color_white: Color = Color("ffffff")

func _ready():
	texture_rect.texture = indicator.icon
	indicator_label.text = indicator.name
	amount_label.text = str(indicator.value)
	Messenger.INDICATOR_CHANGED.connect(update_labels)

func update_labels():
	if indicator.value == float(amount_label.text):
		return
	
	var color = color_green if indicator.value > float(amount_label.text) else color_red
	
	
	var color = color_green if indicator.value > float(amount_label.text) else color_red
	
	amount_label.text = str(indicator.value)
	
	tween = create_tween()
	tween.parallel().tween_property(amount_label, "modulate", color, 0.25).set_delay(0.1).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)
	tween.parallel().tween_property(amount_label, "modulate", color_white, 0.2).set_delay(0.4).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_OUT)

