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

func _process(_delta):
	update_gauge()

func _ready():
	label.text = indicator.name
	logo.texture = indicator.icon
	if indicator.type == Indicator.INDICATOR.RANGE:
		show_range()
	elif indicator.type == Indicator.INDICATOR.NUMBER:
		show_number()
	update_gauge()

func update_gauge():
	var size_x = clamp(indicator.value / 100.0, 0.0, 1.0) * max_size_gauge
	gauge.size.x = lerp(gauge.size.x, clamp(size_x, min_size_gauge, max_size_gauge), 0.1) 
	label_number.text = str(indicator.value)

func show_range():
	gauge_container.show()
	number_container.hide()

func show_number():
	gauge_container.hide()
	number_container.show()
