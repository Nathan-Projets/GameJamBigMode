extends CharacterBody3D

signal citizen_arrived_parlor

enum STATE {
	WAIT,
	WALK_TO_PARLOR,
	SPEAK,
	WALK_TO_DOOR
}

@export var speed_move: float = 30
@export var state: STATE = STATE.WALK_TO_PARLOR
@export var target: PathFollow3D

var direction: int = 1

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

func move(delta: float):
	target.set_progress(target.get_progress() + speed_move * delta * direction)
	if (target.get_progress_ratio() == 1 && state == STATE.WALK_TO_PARLOR) :
		state = STATE.SPEAK
		emit_signal("citizen_arrived_parlor")

func toggle_direction():
	direction = 1 if direction < 0 else -1

func kick_out():
	toggle_direction()
	state = STATE.WALK_TO_DOOR

func kill():
	queue_free()
