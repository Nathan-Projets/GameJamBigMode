extends Resource

class_name Consequence

@export_group("Properties")
@export var indicator: Indicator
@export var amount: float
@export var function: String = ""

func _handle(target_object: Node):
	indicator._set_indicator(amount)
	if not (target_object == null):
		if (target_object.has_method(function)):
			target_object.call(function)
