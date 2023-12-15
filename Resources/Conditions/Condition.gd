extends Resource

class_name Condition

enum COMPARAISON {
	LESS,
	EQUALS,
	GREATER
}

@export_group("Properties")
@export var indicator: Indicator
@export var type: COMPARAISON 
@export var threshold: float

func _fulfilled() -> bool:
	match type:
		COMPARAISON.LESS:
			return indicator.value < threshold
		COMPARAISON.GREATER:
			return indicator.value > threshold
		COMPARAISON.EQUALS:
			return indicator.value == threshold
	
	return false
