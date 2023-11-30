extends Resource

class_name Condition

@export_group("Properties")
@export var indicator: Indicator
@export_range(0, 100) var threshold: float

func _fulfilled(value: float) -> bool: 
	if value <= threshold: # could be a one line return but I want to print
		print("Condition ", indicator.name, " fullfilled.")
		return true
	else:
		return false
