extends Node

@export var factions: Factions

@onready var events = $"../AnimationPlayer"
@onready var protections_in_cooldown: Array[Protection] = []

func _ready():
	Messenger.EVENT_REVOLT.connect(revolt_handler)
	Messenger.EVENT_ASSASSINATION.connect(assassin_handler)
	Messenger.PROTECTION_USED.connect(add_protection_queue)
	Messenger.REQUEST_RESOLVED.connect(update_protections_cooldown)

func update_protections_cooldown():
	for protection in protections_in_cooldown:
		protection._update()

func add_protection_queue(protection: Protection):
	protections_in_cooldown.append(protection)

func check_protection(event: Event, emitter: Faction):
	for faction in factions.factions:
		var protection_returned = faction._can_protect(event, emitter)
		if protection_returned != null:
			protection_returned._use()
			return true
	return false

func revolt_handler(event: Event, emitter: Faction):
	# check protection
	var protection_used = check_protection(event, emitter)
	if protection_used:
		print("REVOLT SHOULD HAVE HAPPENNED BUT ALAS, A FACTION PROTECTED YOU...")
		return
	print("REVOLT")
	start(event)

func assassin_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		print("ASSASSINS HAVE BEEN KILLED, YOU ARE A LUCKY ONE AREN'T YOU ??")
		return
	print("ASSASSINATED")
	start(event)

func start(event: Event):
	events.play(event.uid)
