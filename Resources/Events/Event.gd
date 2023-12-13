extends Resource

class_name Event

enum COMPARAISON {
	OR,
	AND
}

@export_group("Properties")
@export var uid: String
@export var name: String
@export var description: String
@export var conditions: Array[Condition] = []
@export var condition_comparator: COMPARAISON = COMPARAISON.AND

func _check_and_handle(faction: Faction):
	if condition_comparator == COMPARAISON.AND:
		for condition in conditions:
			if (!condition._fulfilled()):
				return
	elif condition_comparator == COMPARAISON.OR:
		var fulfilled := false
		for condition in conditions:
			if (condition._fulfilled()):
				fulfilled = true
				break
		if !fulfilled:
			return
	else:
		# Maybe implement XOR in the future idk
		return
	
	_handle(faction)

func _handle(faction: Faction):
	Messenger[str("EVENT_", uid.to_upper())].emit(self, faction)
	Messenger.EVENT.emit(self)
