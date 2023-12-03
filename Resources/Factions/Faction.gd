extends Resource

class_name Faction

@export_group("Properties")
@export var name: String
@export var events: Array[Event] = []
@export var protections: Array[Protection] = []

func _manage():
	for event in events:
		event._check_and_handle(self)

func _equals(faction: Faction):
	return faction.name == name

func _can_protect(event: Event, faction: Faction) -> Protection:
	for protection in protections:
		if protection._can_protect(event, faction):
			return protection
	return null
