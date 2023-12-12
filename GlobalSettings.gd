extends Node

@export var audio_bus_master := "Master"
@export var audio_bus_music := "Music"
@export var audio_bus_sound := "Sounds"

@onready var bus_master := AudioServer.get_bus_index(audio_bus_master)
@onready var bus_music := AudioServer.get_bus_index(audio_bus_music)
@onready var bus_sounds := AudioServer.get_bus_index(audio_bus_sound)

func _ready():
	init()

func init():
	update_master_volume(Save.data.master_volume)
	update_music_volume(Save.data.music_volume)
	update_sounds_volume(Save.data.sound_volume)
	toggle_fullscreen(Save.data.fullscreen)

func update_master_volume(volume: float) -> void:
	if bus_master == -1:
		print("No bus of this name: ", bus_master)
	else:
		AudioServer.set_bus_volume_db(bus_master, linear_to_db(volume))

func update_music_volume(volume: float) -> void:
	if bus_music == -1:
		print("No bus of this name: ", bus_music)
	else:
		AudioServer.set_bus_volume_db(bus_music, linear_to_db(volume))

func update_sounds_volume(volume: float) -> void:
	if bus_sounds == -1:
		print("No bus of this name: ", bus_sounds)
	else:
		AudioServer.set_bus_volume_db(bus_sounds, linear_to_db(volume))

func toggle_fullscreen(value: bool) -> void:
	if value:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
