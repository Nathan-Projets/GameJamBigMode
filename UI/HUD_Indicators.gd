extends CanvasLayer

@onready var indicator_component: PackedScene = preload("res://UI/indicator_component.tscn")
@onready var indicators_ref: Indicators = null
@onready var influences = $influences
@onready var currencies = $currencies

func init_hud(indicators: Indicators):
	indicators_ref = indicators
	for indicator in indicators.indicators:
		var child = indicator_component.instantiate()
		child.indicator = indicator
		
		if indicator.type == Indicator.INDICATOR.NUMBER:
			currencies.add_child(child)
		elif indicator.type == Indicator.INDICATOR.RANGE:
			influences.add_child(child)
