extends Node

@export var factions: Factions

@onready var events = $"../AnimationPlayer"
@onready var protections_in_cooldown: Array[Protection] = []
@onready var music_gameplay = $"../MusicGameplay"
@onready var music_game_over = $"../MusicGameOver"

var protection_component: PackedScene = preload("res://UI/hud_component_protection.tscn")
var event_component: PackedScene= preload("res://UI/hud_component_event.tscn")

func _ready():
	Messenger.PROTECTION_USED.connect(add_protection_queue)
	Messenger.REQUEST_RESOLVED.connect(update_protections_cooldown)
	
	Messenger.EVENT_REVOLT.connect(revolt_handler)
	Messenger.EVENT_ASSASSINATION.connect(assassin_handler)
	Messenger.EVENT_BANKRUPT.connect(bankrupt_handler)
	Messenger.EVENT_MAGES_PUPPET.connect(puppet_handler)
	Messenger.EVENT_ARMY_COUP.connect(coup_handler)
	Messenger.EVENT_CHURCH_HERESY.connect(church_handler)
	Messenger.EVENT_NEIGHBOURS_INVASION.connect(neighbours_handler)

func update_protections_cooldown():
	for protection in protections_in_cooldown:
		protection._update()

func add_protection_queue(protection: Protection):
	protections_in_cooldown.append(protection)
	show_protection_hud(protection)

func check_protection(event: Event, emitter: Faction):
	for faction in factions.factions:
		var protection_returned = faction._can_protect(event, emitter)
		if protection_returned != null:
			protection_returned._use()
			return true
	return false

func show_protection_hud(protection: Protection):
	var protection_hud = protection_component.instantiate()
	protection_hud.description_text = protection.description
	add_child(protection_hud)

func event_hud_handler(event: Event):
	var event_hud = event_component.instantiate()
	event_hud.name_event = event.name.to_upper()
	event_hud.description_text = event.description
	add_child(event_hud)

func church_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		return
	event_hud_handler(event)
	start(event)

func neighbours_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		return
	event_hud_handler(event)
	start(event)

func revolt_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		return
	event_hud_handler(event)
	start(event)

func assassin_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		return
	event_hud_handler(event)
	start(event)

func bankrupt_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		return
	event_hud_handler(event)
	start(event)

func puppet_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		return
	event_hud_handler(event)
	start(event)

func coup_handler(event: Event, emitter: Faction):
	var protection_used = check_protection(event, emitter)
	if protection_used:
		return
	event_hud_handler(event)
	start(event)

func start(event: Event):
	music_gameplay.stop()
	music_game_over.play()
	Messenger.EVENT_START.emit(event)
	if events.has_animation(event.uid):
		events.play(event.uid)
		await events.animation_finished
		Messenger.GAME_OVER.emit(event.description)
	else:
		print("Event ", event.uid, " started. Must implement this animation so something happens.")
		Messenger.GAME_OVER.emit(event.description)
