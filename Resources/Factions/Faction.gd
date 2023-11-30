extends Resource

class_name Faction

@export_group("Properties")
@export var name: String
@export var events: Array[Event] = []

func _manage():
	for event in events:
		event._check_and_handle()
