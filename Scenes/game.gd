extends Node

@export var indicators: Indicators

func _ready():
	indicators.init()
	StateGame.NEW_GAME.connect(reset)
	StateGame.RESTART.connect(reset)

func reset():
	indicators.reset()
