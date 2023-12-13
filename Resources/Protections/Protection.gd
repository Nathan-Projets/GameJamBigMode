extends Resource

class_name Protection

enum COMPARAISON {
	OR,
	AND
}

@export_group("Properties")
@export var event: Event
@export var description: String
@export var against: Faction = null # protection against the faction responsible for the event
@export var conditions: Array[Condition]
@export var condition_comparator: COMPARAISON = COMPARAISON.AND
@export var cooldown_requests: int = 3 # number of requests to solve before this protection can be used again
var cooldown: int = 0

func _can_protect(event_h: Event, against_faction: Faction) -> bool:
	if not _is_active() or not _equals(event_h):
		return false
	
	if against != null:
		return _verify_conditions() && against._equals(against_faction)
	return _verify_conditions()

func _verify_conditions() -> bool:
	if condition_comparator == COMPARAISON.AND:
		for condition in conditions:
			if !condition._fulfilled():
				return false
		return true
	
	elif condition_comparator == COMPARAISON.OR:
		var fulfilled := false
		for condition in conditions:
			if (condition._fulfilled()):
				fulfilled = true
				break
		return fulfilled
	
	return false

func _is_active() -> bool:
	return cooldown == 0

func _equals(event_h: Event) -> bool:
	return event_h.uid == event.uid

func _update():
	if cooldown > 0:
		cooldown -= 1

func _use():
	cooldown = cooldown_requests
	Messenger.PROTECTION_USED.emit(self)
