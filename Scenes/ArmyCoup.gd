extends Node

@export var event_export: Event

@onready var guards = $"../../Guards"
@onready var player = $"../../Player"
@onready var spawner = $"../../Spawner"

func _ready():
	Messenger.EVENT_START.connect(start_event)
	Messenger.GUARD_ARRIVED.connect(guards_look)

func start_event(event: Event):
	if event.uid == event_export.uid:
		spawner.spawn_guards()

func guards_look():
	for guard in guards.get_children():
		guard.look(player.global_transform.origin)
