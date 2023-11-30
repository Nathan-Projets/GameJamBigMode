extends Resource

class_name Event

@export_group("Properties")
@export var conditions: Array[Condition] = []

func _check_and_handle():
	for condition in conditions:
		if (condition._fulfilled(50.0)): # how to pass value from the real indicator ?
			_handle()

func _handle():
	print("This event happened !")
