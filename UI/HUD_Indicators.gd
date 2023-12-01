extends CanvasLayer

@onready var indicator_component: PackedScene = preload("res://UI/hud_component_indicator.tscn")
@onready var indicators_ref: Indicators = null
@onready var influences = $influences
@onready var currencies = $currencies

var chidren_ref: Array = []

func init_hud(indicators: Indicators):
	indicators_ref = indicators
	for indicator in indicators.indicators:
		var child = indicator_component.instantiate()
		child.texture = indicator.icon
		child.slider_value = indicator.value
		
		if indicator.type == Indicator.INDICATOR.NUMBER:
			currencies.add_child(child)
			child.show_number()
		elif indicator.type == Indicator.INDICATOR.RANGE:
			influences.add_child(child)
			child.show_range()
			
		chidren_ref.append(child)

func update_hud():
	var idx = 0
	for indicator in indicators_ref.indicators:
		var child = chidren_ref[idx]
		child.update_indicator(indicator.value)
		idx += 1
