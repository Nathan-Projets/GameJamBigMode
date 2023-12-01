extends Resource

class_name Indicator

@export_group("Properties")
@export var name: String
@export_range(0, 100) var value: float

func _set_indicator(amount: float):
	value = clamp(value + amount, 0, 100)
	emit_changed()
