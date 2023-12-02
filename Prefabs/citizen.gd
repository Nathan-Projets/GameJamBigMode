extends CharacterBody3D

signal citizen_arrived_parlor(Quest)
signal citizen_dead(Node)

enum STATE {
	WAIT,
	WALK_TO_PARLOR,
	SPEAK,
	WALK_TO_DOOR,
	DEAD,
	REVOLT
}

@export var speed_move: float = 60
@export var state: STATE = STATE.WAIT
@export var target: PathFollow3D

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var direction: int = 1
var target_wait: float = 0.0
var target_freely: Vector3 = Vector3.ZERO
var processed: bool = false

# private
@onready var faction: Faction = null
@export var problem: Quest

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	move_and_slide()
	
	match state:
		STATE.WAIT:
			switch_waiting_place(delta)
		STATE.WALK_TO_PARLOR:
			move(delta)
		STATE.WALK_TO_DOOR:
			move(delta)
		STATE.SPEAK:
			pass
		STATE.REVOLT:
			move_freely(delta)
		STATE.DEAD:
			emit_signal("citizen_dead", self)
			#queue_free()
			#get_parent().queue_free()

func move_freely(_delta):
	var dir = (target_freely - global_transform.origin).normalized()
	if target_freely.distance_squared_to(global_transform.origin) < 20:
		velocity.x = 0.0
		velocity.z = 0.0
		wait()
		return
	
	if dir:
		velocity.x = dir.x * speed_move
		velocity.z = dir.z * speed_move
	
	move_and_slide()

func switch_waiting_place(delta: float):
	if (target.get_progress_ratio() < target_wait):
		target.set_progress(target.get_progress() + speed_move * delta * direction)

func move(delta: float):
	target.set_progress(target.get_progress() + speed_move * delta * direction)
	if (target.get_progress_ratio() == 1 && state == STATE.WALK_TO_PARLOR):
		state = STATE.SPEAK
		emit_signal("citizen_arrived_parlor", problem)
	if (target.get_progress_ratio() == 0 && state == STATE.WALK_TO_DOOR):
		state = STATE.DEAD

func revolt():
	state = STATE.REVOLT
	var player = get_tree().get_nodes_in_group("player")[0]
	var random_angle = (randi() % 61) - 30.5 # random number between -45 and 45
	
	var target_x = player.global_transform.origin.x + 15 * cos(deg_to_rad(90 + random_angle))
	var target_y = 0.0
	var target_z = player.global_transform.origin.z + 15 * sin(deg_to_rad(90 + random_angle))
	
	target_freely = Vector3(target_x, target_y, target_z)

func toggle_direction():
	direction = 1 if direction < 0 else -1

func wait():
	state = STATE.WAIT

func go_to_parlor():
	state = STATE.WALK_TO_PARLOR
	processed = true

func kick_out():
	toggle_direction()
	state = STATE.WALK_TO_DOOR

func kill():
	state = STATE.DEAD

func has_faction():
	return faction != null
