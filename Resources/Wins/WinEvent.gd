extends Resource

class_name WinEvent

@export_group("Properties")
@export var uid: String
@export var name: String
@export var description: String
@export var conditions: Array[Condition] = []

func _check_and_handle():
	for condition in conditions:
		if (!condition._fulfilled()):
			return
	
	_handle()

func _handle():
	Messenger.WIN.emit(self)
