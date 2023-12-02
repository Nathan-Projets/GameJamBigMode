extends Path3D

signal citizen_arrived_parlor
signal citizen_exited

var citizen_component: PackedScene = preload("res://Prefabs/citizen.tscn")

@export var quests_categories: Array[Quests] = []
@export var factions: Factions
@export var number_of_citizens: int = 1

@onready var spawn_timer = $SpawnTimer
@onready var citizens: Array = []

func _ready():
	randomize()

func _process(_delta):
	if citizens.size() > 0 :
		if !citizens[0].processed:
			citizens[0].go_to_parlor()
		update_citizen_waiting()

func spawn():
	if (citizens.size() <= number_of_citizens):
		spawn_citizen()

func spawn_citizen_revolt(number: int):
	for citizen in citizens:
		citizen.kill()
	
	for i in number:
		var citizen = citizen_component.instantiate()
		add_child(citizen)
		citizen.global_transform.origin = curve.get_point_position(0)
		citizen.revolt()
	
	spawn_timer.stop()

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
	citizen.target_wait = 0.1 + 0.1 * (number_of_citizens - citizens.size())
	citizen.citizen_arrived_parlor.connect(_on_citizen_citizen_arrived_parlor)
	citizen.citizen_exited.connect(_on_citizen_exited)
	citizen.citizen_dead.connect(_on_citizen_dead)
	path_follow.add_child(citizen)
	citizens.append(citizen)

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

func _on_citizen_exited():
	emit_signal("citizen_exited")

func _on_citizen_dead(citizen: Node):
	citizen.get_parent().queue_free()
	citizen.queue_free()
	citizens.pop_front()

func update_citizen_waiting():
	for i in range(1, len(citizens)): 
		citizens[i].target_wait = 0.05 + 0.05 * (number_of_citizens - i)

func get_actual_citizen() -> Node:
	return citizens[0]
