extends Node

const SAVE_FILE = "user://config_file.save"

var data = {}

func _ready():
	load_data()
	data.firstgame = true

func load_data():
	if FileAccess.file_exists(SAVE_FILE):
		var file = FileAccess.open(SAVE_FILE, FileAccess.READ)
		data = file.get_var()
	else:
		data = {
			"master_volume": 0.5,
			"music_volume": 1.0,
			"sound_volume": 1.0,
			"fullscreen": false,
			"firstgame": true
		}
		save_data()
	print("Settings loaded.")
	Messenger.MUSIC_LOADED.emit()

func save_data():
	var file = FileAccess.open(SAVE_FILE, FileAccess.WRITE)
	file.store_var(data)
	file = null
