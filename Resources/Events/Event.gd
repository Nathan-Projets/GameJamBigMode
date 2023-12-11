extends Resource

class_name Event

@export_group("Properties")
@export var uid: String
@export var name: String
@export var description: String
@export var conditions: Array[Condition] = []

func _check_and_handle(faction: Faction):
	for condition in conditions:
		if (!condition._fulfilled()):
			return
	
	_handle(faction)

func _handle(faction: Faction):
	Messenger[str("EVENT_", uid.to_upper())].emit(self, faction)
	Messenger.EVENT.emit(self)
