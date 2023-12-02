extends Resource

class_name Indicators

@export_group("Properties")
@export var indicators: Array[Indicator] = []

func get_indicator(indicator_name: String) -> Indicator:
	for indicator in indicators:
		if indicator.name.to_lower() == indicator_name.to_lower():
			return indicator
	return null
