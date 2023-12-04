extends Control

@export var indicator: Indicator

@onready var label = $TextureRect/Label
@onready var logo = $LogoBackground/Logo

@onready var gauge_container = $GaugeBackground
@onready var gauge = $GaugeBackground/Gauge

@onready var number_container = $NumberBackground
@onready var label_number = $NumberBackground/Label

var max_size_gauge := 192.0
var min_size_gauge := 12.0

var tween : Tween

func _ready():
	label.text = indicator.name
	logo.texture = indicator.icon
	if indicator.type == Indicator.INDICATOR.RANGE:
		show_range()
	elif indicator.type == Indicator.INDICATOR.NUMBER:
		show_number()
	
	update_gauge()
	
	Messenger.INDICATOR_CHANGED.connect(update_gauge)

func update_gauge():
	var size_x = clamp(indicator.value / 100.0, 0.0, 1.0) * max_size_gauge
	tween = create_tween()
	tween.tween_property(gauge, "size:x", size_x, 0.2).set_trans(Tween.TRANS_QUINT).set_ease(Tween.EASE_IN)
	label_number.text = str(indicator.value)

func show_range():
	gauge_container.show()
	number_container.hide()

func show_number():
	gauge_container.hide()
	number_container.show()
