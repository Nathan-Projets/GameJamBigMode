extends Node3D

@export var factions: Factions
@export var indicators: Indicators

@onready var animation_player = $AnimationPlayer

@onready var hud_quests = $HUD_Quests
@onready var hud_indicators = $HUD_Indicators

@onready var spawner = $Spawner
@onready var player = $Player

func _ready():
	GlobalVariable.init()
	hud_indicators.init_hud(indicators)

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
	handle_aftermath()
	hud_indicators.update_hud()
	spawner.get_actual_citizen().kick_out()
	player.unlock()
	Messenger.REQUEST_RESOLVED.emit()

func handle_aftermath():
	for faction in factions.factions:
		faction._manage()
