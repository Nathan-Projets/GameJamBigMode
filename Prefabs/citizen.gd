extends CharacterBody3D

signal citizen_arrived_parlor(Quest)

enum STATE {
	WAIT,
	WALK_TO_PARLOR,
	SPEAK,
	WALK_TO_DOOR,
	DEAD
}

@export var speed_move: float = 30
@export var state: STATE = STATE.WAIT
@export var target: PathFollow3D

var direction: int = 1

# private
@onready var faction: Faction = null
@export var problem: Quest

func _physics_process(delta):
	match state:
		STATE.WAIT:
			pass
		STATE.WALK_TO_PARLOR:
			move(delta)
		STATE.WALK_TO_DOOR:
			move(delta)
		STATE.SPEAK:
			pass
		STATE.DEAD:
			queue_free()
			get_parent().queue_free()

func move(delta: float):
	target.set_progress(target.get_progress() + speed_move * delta * direction)
	if (target.get_progress_ratio() == 1 && state == STATE.WALK_TO_PARLOR):
		state = STATE.SPEAK
		emit_signal("citizen_arrived_parlor", problem)
	if (target.get_progress_ratio() == 0 && state == STATE.WALK_TO_DOOR):
		state = STATE.DEAD

func toggle_direction():
	direction = 1 if direction < 0 else -1

func go_to_parlor():
	state = STATE.WALK_TO_PARLOR

func kick_out():
	toggle_direction()
	state = STATE.WALK_TO_DOOR

func kill():
	state = STATE.DEAD

func has_faction():
	return faction != null
