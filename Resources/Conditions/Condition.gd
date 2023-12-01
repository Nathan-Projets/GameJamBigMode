extends Resource

class_name Condition

@export_group("Properties")
@export var indicator: Indicator
@export_range(0, 100) var threshold: float

func _fulfilled() -> bool:
	print(indicator.name, " : ", indicator.value, " against threshold ", threshold) 
	if indicator.value <= threshold:
		print("Condition ", indicator.name, " fullfilled.")
		return true
	else:
		return false
