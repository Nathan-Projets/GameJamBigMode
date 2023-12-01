extends Resource

class_name Condition

@export_group("Properties")
@export var indicator: Indicator
@export_range(0, 100) var threshold: float

func _fulfilled() -> bool:
	return indicator.value <= threshold
