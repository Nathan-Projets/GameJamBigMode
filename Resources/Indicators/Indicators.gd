extends Resource

class_name Indicators

@export_group("Properties")
@export var indicators: Array[Indicator] = []

func get_indicator(indicator_name: String) -> Indicator:
	for indicator in indicators:
		if indicator.uid.to_lower() == indicator_name.to_lower():
			return indicator
	return null

func reset():
	for indicator in indicators:
		indicator._reset()

func init():
	for indicator in indicators:
		indicator.init()
