extends CanvasLayer

var master_old_value
var music_old_value
var sounds_old_value
var fullscreen_old_value

@onready var master_volume = $MarginContainer/VBoxContainer/OptionsContainer/MasterVolume/HSlider
@onready var music_volume = $MarginContainer/VBoxContainer/OptionsContainer/MusicVolume/HSlider
@onready var sounds_volume = $MarginContainer/VBoxContainer/OptionsContainer/SoundsVolume/HSlider
@onready var fullscreen_toggle = $MarginContainer/VBoxContainer/OptionsContainer/FullScreenToggle/CheckBox

func _ready():
	master_volume.value = db_to_linear(Save.data.master_volume)
	master_old_value = master_volume.value
	
	music_volume.value = db_to_linear(Save.data.music_volume)
	music_old_value = music_volume.value
	
	sounds_volume.value = db_to_linear(Save.data.sound_volume)
	sounds_old_value = sounds_volume.value
	
	fullscreen_toggle.button_pressed = Save.data.fullscreen
	fullscreen_toggle.update_hud()
	fullscreen_old_value = fullscreen_toggle.button_pressed

func _on_cancel_button_pressed() -> void:
	GlobalSettings.update_master_volume(master_old_value)
	GlobalSettings.update_music_volume(music_old_value)
	GlobalSettings.update_sounds_volume(sounds_old_value)
	GlobalSettings.toggle_fullscreen(fullscreen_old_value)
	quit()

func _on_confirm_button_pressed() -> void:
	Save.data.master_volume = linear_to_db(master_volume.value)
	Save.data.music_volume = linear_to_db(music_volume.value)
	Save.data.sound_volume = linear_to_db(sounds_volume.value)
	Save.data.fullscreen = fullscreen_toggle.button_pressed
	Save.save_data()
	quit()

func quit() -> void:
	queue_free()
	StateGame.PAUSE.emit()

func _on_master_value_changed(value) -> void:
	GlobalSettings.update_master_volume(value)

func _on_music_value_changed(value) -> void:
	GlobalSettings.update_music_volume(value)

func _on_sounds_value_changed(value) -> void:
	GlobalSettings.update_sounds_volume(value)

func _on_fullscreen_toggled(button_pressed) -> void:
	GlobalSettings.toggle_fullscreen(button_pressed)
