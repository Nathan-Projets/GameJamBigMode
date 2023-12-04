extends Node

@export var factions: Factions

@onready var events = $"../AnimationPlayer"
@onready var protections_in_cooldown: Array[Protection] = []

func _ready():
	Messenger.PROTECTION_USED.connect(add_protection_queue)
	Messenger.REQUEST_RESOLVED.connect(update_protections_cooldown)
	
	Messenger.EVENT_REVOLT.connect(revolt_handler)
	Messenger.EVENT_ASSASSINATION.connect(assassin_handler)
	Messenger.EVENT_BANKRUPT.connect(bankrupt_handler)
	Messenger.EVENT_MAGES_PUPPET.connect(puppet_handler)
	Messenger.EVENT_ARMY_COUP.connect(coup_handler)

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
	var protection_used = check_protection(event, emitter)
	if protection_used:
		print("REVOLT SHOULD HAVE HAPPENED BUT ALAS, A FACTION PROTECTED YOU...")
		return
	Messenger.GAME_OVER.emit(event.description)
	start(event)

func assassin_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		print("ASSASSINS HAVE BEEN KILLED, YOU ARE A LUCKY ONE AREN'T YOU ??")
		return
	Messenger.GAME_OVER.emit(event.description)
	start(event)

func bankrupt_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		print("NO MONEY ?? IT SHOULD HAVE BEEN THE END BUT A KIND FACTION GAVE YOU SOME CHANGE..")
		return
	Messenger.GAME_OVER.emit(event.description)
	start(event)

func puppet_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		print("ANGRY MAGES ALMOST TRANSFORMED YOU INTO THEIR PUPPET, YOU WERE SAVED...")
		return
	Messenger.GAME_OVER.emit(event.description)
	start(event)

func coup_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		print("THE ARMY LED A COUP AGAINST YOU, FORTUNATELY THEY HAVE BEEN REPELLED...")
		return
	Messenger.GAME_OVER.emit(event.description)
	start(event)

func start(event: Event):
	if events.has_animation(event.uid):
		events.play(event.uid)
	else:
		print("Event ", event.uid, " started. Must implement this animation so something happens.")
