extends Path3D

signal citizen_arrived_parlor

var citizen_component: PackedScene = preload("res://Prefabs/citizen.tscn")

@export var quests_categories: Array[Quests] = []
@export var factions: Factions

@onready var spawn_timer = $SpawnTimer

func _ready():
	randomize()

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
	citizen.faction = choose_random_faction()
	var problem = choose_random_quest(citizen.faction)
	if (problem == null):
		print("Skip spawning this citizen.")
		citizen.queue_free()
		return
	citizen.problem = problem
	citizen.target = path_follow
	citizen.citizen_arrived_parlor.connect(_on_citizen_citizen_arrived_parlor)
	path_follow.add_child(citizen)
	
	await get_tree().create_timer(0.3).timeout
	citizen.go_to_parlor()

func choose_random_faction() -> Faction:
	var random_faction_idx = randi() % factions.factions.size()
	if (random_faction_idx == null):
		print("No faction found.")
		return
	var faction = factions.factions[random_faction_idx]
	return faction

func choose_random_quest(faction: Faction) -> Quest:
	var quests = get_faction_quests(faction)
	if (quests == null):
		print("No quests found for this faction.")
		return
	var random_quest_idx = randi() % quests.quests.size()
	var quest = quests.quests[random_quest_idx]
	return quest

func get_faction_quests(faction: Faction) -> Quests:
	for quests_category in quests_categories:
		if (quests_category.faction.name == faction.name):
			return quests_category
	return null

func _on_citizen_citizen_arrived_parlor(citizen_quest: Quest):
	emit_signal("citizen_arrived_parlor", citizen_quest)

func get_actual_citizen() -> Node:
	return get_child(1).get_child(0)
