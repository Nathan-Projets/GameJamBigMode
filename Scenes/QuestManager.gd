extends Node

@export var indicators: Indicators
@export var quests_categories: Array[Quests]

@onready var quest_generator = $QuestGenerator

func _ready():
	Messenger.DATA_LOADED.connect(init)

func init():
	quest_generator.init(indicators, quests_categories)
