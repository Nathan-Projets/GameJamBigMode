extends CanvasLayer

@onready var description = $Label

func _ready():
	Messenger.GAME_OVER.connect(change_description)

func change_description(reason: String):
	description.text = reason
