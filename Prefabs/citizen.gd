extends CharacterBody3D

signal citizen_arrived_parlor(Quest)
signal citizen_exited
signal citizen_dead(Node)

enum STATE {
	WAIT,
	WALK_TO_PARLOR,
	SPEAK,
	WALK_TO_DOOR,
	DEAD,
	REVOLT,
	ANGRY
}

@export var speed_move: float = 30
@export var state: STATE = STATE.WAIT
@export var target: PathFollow3D

@onready var animation_player = $AnimationPlayer
@onready var cat_anims = $"cat+anims"

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var direction: int = 1
var target_wait: float = 0.0
var target_freely: Vector3 = Vector3.ZERO
var processed: bool = false

# private
@onready var faction: Faction = null
@export var problem: Quest

func _ready():
	animation_player = cat_anims.get_node("AnimationPlayer")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	move_and_slide()
	
	match state:
		STATE.WAIT:
			switch_waiting_place(delta)
		STATE.WALK_TO_PARLOR:
			move(delta)
			if not animation_player.is_playing():
				play_event("running")
		STATE.WALK_TO_DOOR:
			move(delta)
			if not animation_player.is_playing():
				play_event("running")
		STATE.SPEAK:
			implore()
		STATE.REVOLT:
			move_freely(delta)
		STATE.DEAD:
			emit_signal("citizen_dead", self)
		STATE.ANGRY:
			play_event("sad")

func move_freely(_delta):
	var dir = (target_freely - global_transform.origin).normalized()
	if target_freely.distance_squared_to(global_transform.origin) < 20:
		velocity.x = 0.0
		velocity.z = 0.0
		angry()
		return
	
	if dir:
		velocity.x = dir.x * speed_move
		velocity.z = dir.z * speed_move
	
	move_and_slide()

func play_event(event: String):
	animation_player.play(event)

func switch_waiting_place(delta: float):
	if target == null:
		return
	
	if (target.get_progress_ratio() < target_wait):
		target.set_progress(target.get_progress() + speed_move * delta * direction)

func move(delta: float):
	target.set_progress(target.get_progress() + speed_move * delta * direction)
	if (target.get_progress_ratio() == 1 && state == STATE.WALK_TO_PARLOR):
		speak()
		emit_signal("citizen_arrived_parlor", problem)
	if (target.get_progress_ratio() == 0 && state == STATE.WALK_TO_DOOR):
		state = STATE.DEAD
		emit_signal("citizen_exited")		

func revolt():
	state = STATE.REVOLT
	var player = get_tree().get_nodes_in_group("player")[0]
	var random_angle = (randi() % 61) - 30.5 # random number between -45 and 45
	var random_distance = randi() % 10
	
	var target_x = player.global_transform.origin.x + (10 + random_distance) * cos(deg_to_rad(90 + random_angle))
	var target_y = 0.0
	var target_z = player.global_transform.origin.z + (10 + random_distance) * sin(deg_to_rad(90 + random_angle))
	
	target_freely = Vector3(target_x, target_y, target_z)

func implore():
	if not animation_player.is_playing():
		var random_implore_index = randi() % 2
		if random_implore_index == 0:
			play_event("Implore_standing")
		else:
			play_event("Implore_knees")

func toggle_direction():
	direction = 1 if direction < 0 else -1
	cat_anims.rotate_y(deg_to_rad(180))

func wait():
	state = STATE.WAIT
	play_event("idle")

func speak():
	state = STATE.SPEAK
	if animation_player.is_playing():
		animation_player.stop()

func angry():
	state = STATE.ANGRY

func go_to_parlor():
	state = STATE.WALK_TO_PARLOR
	processed = true
	play_event("running")

func kick_out():
	toggle_direction()
	state = STATE.WALK_TO_DOOR
	play_event("running")

func kill():
	state = STATE.DEAD
	play_event("Death_forward")

func has_faction():
	return faction != null

func jump():
	if is_on_floor():
		velocity.y = 2
	move_and_slide()
