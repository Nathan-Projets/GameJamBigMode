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
@export var value: float = 50.0
@export var icon: Texture2D

var _default_value: float = -10.0

func init():
	_default_value = value

func _set_indicator(amount: float):
	if type == INDICATOR.RANGE:
		value = clamp(value + amount, 0, 100)
	elif type == INDICATOR.NUMBER:
		value = clamp(value + amount, 0, INF)
	
	Messenger.INDICATOR_CHANGED.emit()

func _reset():
	value = _default_value
	Messenger.INDICATOR_CHANGED.emit()
