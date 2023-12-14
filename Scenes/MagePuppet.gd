extends Node

var mage_component: PackedScene = load("res://Prefabs/mage.tscn")

@export var event_export: Event

@onready var world = $"../.."
@onready var player = $"../../Player"

@onready var right_wing_marker = $"../../RightWingMarker"
@onready var left_wing_marker = $"../../LeftWingMarker"
@onready var center_wing_marker = $"../../CenterWingMarker"

var number_mages: int = 2
var number_mages_arrived: int = 0

func _ready():
	Messenger.EVENT_START.connect(spawn_mages)
	Messenger.MAGE_CASTING_FINISHED.connect(_on_mage_casting_spell)

func spawn_mages(event: Event):
	if event.uid != event_export.uid:
		return
	
	for i in number_mages:
		var mage = mage_component.instantiate()
		mage.scale = Vector3(1.5, 1.5, 1.5)
		add_child(mage)
		if i % number_mages == 0:
			mage.global_transform.origin = right_wing_marker.global_transform.origin
		else:
			mage.global_transform.origin = left_wing_marker.global_transform.origin
		mage.move_to(center_wing_marker)

func _on_mage_casting_spell():
	number_mages_arrived += 1
	if number_mages_arrived < number_mages:
		transform_player_into_puppet()

func transform_player_into_puppet():
	player.transform_into_puppet()
	
