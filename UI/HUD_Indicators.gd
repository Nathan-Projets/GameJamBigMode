extends CanvasLayer

@onready var indicator_component: PackedScene = preload("res://UI/hud_component_indicator.tscn")
@onready var indicators_ref: Indicators = null
@onready var v_box_container = $VBoxContainer

func init_hud(indicators: Indicators):
	indicators_ref = indicators
	for indicator in indicators.indicators:
		var child = indicator_component.instantiate()
		child.slider_value = indicator.value
		v_box_container.add_child(child)

func update_hud():
	var idx = 0
	for indicator in indicators_ref.indicators:
		var child = v_box_container.get_child(idx)
		child.update_indicator(indicator.value)
		idx += 1
