extends Path3D

signal citizen_arrived_parlor

var citizen_component: PackedScene = preload("res://Prefabs/citizen.tscn")

@export var quests: Array[Quest] = []
@export var factions: Factions

@onready var spawn_timer = $SpawnTimer

func spawn():
	if (get_child_count() > 1):
		return
	spawn_citizen()

func spawn_citizen_revolt(number: int):
	for i in number:
		var citizen = citizen_component.instantiate()
		add_child(citizen)
		citizen.global_transform.origin = curve.get_point_position(0)
		citizen.revolt()

func spawn_citizen():
	var path_follow = PathFollow3D.new()
	path_follow.loop = false
	add_child(path_follow)
	
	var citizen = citizen_component.instantiate()
	citizen.faction = factions.factions[0]
	citizen.problem = quests[0]
	citizen.target = path_follow
	citizen.citizen_arrived_parlor.connect(_on_citizen_citizen_arrived_parlor)
	path_follow.add_child(citizen)
	
	await get_tree().create_timer(1.0).timeout
	citizen.go_to_parlor()

func _on_citizen_citizen_arrived_parlor(citizen_quest: Quest):
	emit_signal("citizen_arrived_parlor", citizen_quest)

func get_actual_citizen() -> Node:
	return get_child(1).get_child(0)
