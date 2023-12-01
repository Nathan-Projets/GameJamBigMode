extends Resource

class_name Event

signal start_event(String)

@export_group("Properties")
@export var uid: String
@export var conditions: Array[Condition] = []

func _check_and_handle():
	for condition in conditions:
		if (!condition._fulfilled()):
			return
	_handle()

func _handle():
	emit_signal("start_event", uid)
