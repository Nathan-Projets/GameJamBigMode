extends Node3D

@export var factions: Factions
@export var indicators: Indicators

@onready var animation_player = $AnimationPlayer
@onready var quest_generator = $quest_generator

@onready var hud_quests = $HUD_Quests
@onready var hud_indicators = $HUD_Indicators

@onready var spawner = $Spawner
@onready var player = $Player

func _ready():
	Messenger.DATA_LOADED.connect(initialize_quests_resources)
	GlobalVariable.init()
	hud_indicators.init_hud(indicators)
	for faction in factions.factions:
		for event in faction.events:
			event.start_event.connect(_handle_event)

func _handle_event(event: String):
	animation_player.play(event)

func _on_citizen_citizen_arrived_parlor(citizen_quest: Quest):
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	player.lock()
	hud_quests.add_quest(citizen_quest)
	hud_quests.show()

func _on_hud_quests_choice_decided(choice: Choice):
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	hud_quests.hide()
	match choice.type:
		choice.CHOICE.YES:
			Messenger.PLAY_NOD_ANIM.emit("yes")
		choice.CHOICE.NO:
			Messenger.PLAY_NOD_ANIM.emit("no")
		choice.CHOICE.OTHER:
			pass
	choice._handle(spawner.get_actual_citizen())
	hud_indicators.update_hud()
	handle_aftermath()
	spawner.get_actual_citizen().kick_out()
	player.unlock()

func handle_aftermath():
	for faction in factions.factions:
		faction._manage()

func initialize_quests_resources():
	quest_generator.init()



