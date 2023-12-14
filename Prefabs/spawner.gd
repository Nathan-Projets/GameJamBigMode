extends Path3D

signal citizen_arrived_parlor
signal citizen_exited

var citizen_component: PackedScene = preload("res://Prefabs/citizen.tscn")
var guard_component: PackedScene = preload("res://Prefabs/guard.tscn") 

@export var quests_categories: Array[Quests] = []
@export var factions: Factions
@export var number_of_citizens: int = 1

@onready var spawn_timer = $SpawnTimer
@onready var citizens: Array = []
@onready var player = $"../Player"

var stop: bool = false

func _ready():
	randomize()
	Messenger.EVENT_START.connect(_on_event_started)
	Messenger.GAME_OVER.connect(game_over)
	Messenger.WIN.connect(win)

func _process(_delta):
	if !stop:
		if citizens.size() > 0:
			if citizens[0] != null: #ugly way to fix a bug but I don't have a time to think of something better
				if !citizens[0].is_queued_for_deletion():
					if !citizens[0].processed:
						citizens[0].go_to_parlor()
					update_citizen_waiting()

func _on_event_started(_event: Event):
	stop_spawn()

func win(_event: WinEvent):
	stop_spawn()

func game_over(_reason: String):
	stop_spawn()

func stop_spawn():
	stop = true
	for citizen in citizens:
		if citizen != null:
			citizen.kill()
	spawn_timer.stop()

func spawn():
	if !stop:
		if (citizens.size() <= number_of_citizens):
			spawn_citizen()

func spawn_guards():
	stop_spawn()
	
	var origin = curve.get_point_position(0)
	
	for _n in 5:
		for i in range(-2, 3):
			if i == 0:
				continue
			var guard = guard_component.instantiate()
			guard.rotation.y = deg_to_rad(-90.0)
			guard.scale = Vector3(1.5, 1.5, 1.5)
			add_child(guard)
			guard.global_transform.origin = Vector3(origin.x + 5.0 * i, origin.y, origin.z)
			guard.army_coup(Vector3(origin.x + 1.0 * i, origin.y, player.position.z + 10.0))
		await get_tree().create_timer(0.5).timeout

# Called by world animation player
func spawn_citizen_revolt(number: int):
	stop_spawn()
	
	for i in number:
		var citizen = citizen_component.instantiate()
		add_child(citizen)
		citizen.global_transform.origin = curve.get_point_position(0)
		citizen.revolt()
		await get_tree().create_timer(0.1).timeout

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
	if (random_faction_idx == null): # it would never fire, not sure why I put this, I must have been on autopilot mode
		print("No faction found.")
		return
	var faction = factions.factions[random_faction_idx]
	return faction

func choose_random_quest(faction: Faction) -> Quest:
	var quests = get_faction_quests(faction)
	if (quests == null):
		print("No quests found for this faction: ", faction.name)
		return
	var random_quest_idx = randi() % quests.quests.size()
	var quest = quests.quests[random_quest_idx]
	return quest

func get_faction_quests(faction: Faction) -> Quests:
	for quests_category in quests_categories:
		if quests_category.faction.name == faction.name:
			return quests_category
	return null

func _on_citizen_citizen_arrived_parlor(citizen_quest: Quest):
	if !stop:
		emit_signal("citizen_arrived_parlor", citizen_quest)

func _on_citizen_exited():
	emit_signal("citizen_exited")

func _on_citizen_dead(citizen: Node):
	citizen.get_parent().queue_free()
	citizen.queue_free()
	citizens.pop_front()

func update_citizen_waiting():
	for i in range(1, len(citizens)): 
		citizens[i].target_wait = 0.1 + 0.05 * (number_of_citizens - i)

func get_actual_citizen() -> Node:
	if citizens.size() > 0:
		return citizens[0]
	else:
		return null
