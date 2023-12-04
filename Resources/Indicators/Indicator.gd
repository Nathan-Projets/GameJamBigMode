extends Resource

class_name Indicator

enum INDICATOR {
	NUMBER,
	RANGE
}

@export_group("Properties")
@export var uid: String
@export var name: String
@export var type: INDICATOR
@export var value: float
@export var icon: Texture2D

func _set_indicator(amount: float):
	if type == INDICATOR.RANGE:
		value = clamp(value + amount, 0, 100)
		emit_changed()
	elif type == INDICATOR.NUMBER:
		value = clamp(value + amount, 0, INF)
		emit_changed()
	
	Messenger.INDICATOR_CHANGED.emit()
