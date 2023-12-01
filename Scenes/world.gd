extends Node3D

@export var factions: Factions
@export var indicators: Indicators
@onready var animation_player = $AnimationPlayer

@onready var hud_quests = $HUD_Quests
@onready var hud_indicators = $HUD_Indicators

func _ready():
	hud_indicators.init_hud(indicators)
	for faction in factions.factions:
		for event in faction.events:
			event.start_event.connect(_handle_event)

func _handle_event(event: String):
	animation_player.play(event)

func _on_citizen_citizen_arrived_parlor(citizen_quest: Quest):
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$Player.lock()
	hud_quests.add_quest(citizen_quest)
	hud_quests.show()

func _on_hud_quests_choice_decided(choice: Choice):
	$Player.unlock()
	hud_quests.hide()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	var actual_citizen = $Spawner.get_actual_citizen()
	choice._handle(actual_citizen)
	hud_indicators.update_hud()
	handle_aftermath()

func handle_aftermath():
	for faction in factions.factions:
		faction._manage()
