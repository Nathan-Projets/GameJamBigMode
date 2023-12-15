extends Node3D

@export var factions: Factions
@export var indicators: Indicators
@export var win_events: WinEvents

@onready var animation_player = $AnimationPlayer

@onready var hud_quests = $HUD_Quests
@onready var hud_pause_menu = $HUD_Pause_Menu
@onready var hud_indicators = $HUD_Indicators

@onready var spawner = $Spawner
@onready var player = $Player
@onready var assassin = $Assassin

@onready var music_gameplay = $MusicGameplay

var tutorial_component: PackedScene = load("res://UI/hud_tutorial.tscn")
var settings_component: PackedScene = load("res://UI/hud_settings.tscn")
var settings

var win_component: PackedScene = load("res://UI/hud_component_event.tscn")

var is_resolving_quest: bool = false
var game_ended: bool = false

func _ready():
	assassin.hide()
	GlobalVariable.init()
	hud_indicators.init_hud(indicators)
	StateGame.RESTART.connect(restart)
	StateGame.RESUME.connect(resume)
	StateGame.PAUSE.connect(pause)
	StateGame.TUTORIAL.connect(tutorial)
	StateGame.SETTINGS.connect(setting)
	Messenger.WIN.connect(win)
	Messenger.EVENT_START.connect(_on_event_started)
	check_first_game()

func _process(_delta):
	if !game_ended:
		if (Input.is_action_just_pressed("ui_cancel")):
			StateGame.PAUSE.emit()

func tutorial():
	if !(get_tree().paused):
		get_tree().paused = true
	add_child(tutorial_component.instantiate())

func setting():
	settings = settings_component.instantiate()
	add_child(settings)

func restart():
	Load.load_scene(self, "res://Scenes/world.tscn")

func win(event: WinEvent):
	var child_win = win_component.instantiate()
	child_win.name_event = event.name
	child_win.description_text = event.description
	add_child(child_win)
	await child_win.tree_exited
	game_ended = true
	Messenger.WIN_HUD.emit()

func check_first_game():
	if Save.data.has("firstgame"):
		if Save.data.firstgame:
			StateGame.TUTORIAL.emit()
			Save.data.firstgame = false
			Save.save_data()
	else:
		StateGame.TUTORIAL.emit()
		Save.data.firstgame = false
		Save.save_data()

func pause():
	get_tree().paused = true

func resume():
	get_tree().paused = false
	if is_resolving_quest:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _on_event_started(_event: Event):
	game_ended = true

func _on_citizen_citizen_arrived_parlor(citizen_quest: Quest):
	if !game_ended:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		is_resolving_quest = true
		player.lock()
		hud_quests.add_quest(citizen_quest)
		hud_quests.show()

func _on_hud_quests_choice_decided(choice: Choice):
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	is_resolving_quest = false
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
	handle_win()
	var citizen = spawner.get_actual_citizen()
	if citizen and !game_ended:
		spawner.get_actual_citizen().kick_out()
	player.unlock()
	Messenger.REQUEST_RESOLVED.emit()

func handle_aftermath():
	for faction in factions.factions:
		faction._manage()

func handle_win():
	for event in win_events.events:
		event._check_and_handle()

# Testing purpose only
func _on_timer_timeout():
#	var event = load("res://Resources/Events/ArmyCoupEvent.tres")
#	var faction = load("res://Resources/Factions/Military.tres")

	var event = load("res://Resources/Events/AssassinationEvent.tres")
	var faction = load("res://Resources/Factions/DarkGuild.tres")

#	var event = load("res://Resources/Events/RevoltEvent.tres")
#	var faction = load("res://Resources/Factions/Citizen.tres")
#
#	var event = load("res://Resources/Events/MagesPuppetEvent.tres")      
#	var faction = load("res://Resources/Factions/MageGuild.tres")
	
	$HUD_Indicators.hide()
	$HUD_Quests.hide()
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	Messenger.EVENT.emit(event)
	Messenger.EVENT_ASSASSINATION.emit(event, faction)
