extends CharacterBody3D

enum STATE {
	IDLE,
	WALKING,
	RUNNING,
	CASTING
}

@export var speed_move: float = 8

@onready var animation_player = $AnimationPlayer

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var state: STATE = STATE.IDLE
var target: Vector3 = Vector3.ZERO

var tween: Tween

func _process(delta):
	match state:
		STATE.IDLE:
			update_move_animation()
		STATE.WALKING:
			move(delta)
			update_move_animation()
		STATE.RUNNING:
			move(delta)
			look_to()
			update_move_animation()
		STATE.CASTING:
			update_casting_spell()

func move_to(target_node: Node3D):
	target = target_node.global_transform.origin
	state = STATE.WALKING
	look_to()

func move(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	var dir = (target - global_transform.origin).normalized()
	if dir:
		velocity.x = dir.x * speed_move
		velocity.z = dir.z * speed_move
	
	if target.distance_squared_to(global_transform.origin) < 5.0:
		velocity.x = 0.0
		velocity.z = 0.0
		state = STATE.CASTING
		var player = get_tree().get_nodes_in_group("player")[0]
		if player != null:
			look(player.global_transform.origin)
	
	move_and_slide()

func look(target_position: Vector3):
	look_at(target_position, Vector3(0, 1, 0))

func look_to():
	look_at(target, Vector3(0, 1, 0))

func update_casting_spell():
	if animation_player.current_animation != "cast_spell":
		animation_player.play("cast_spell")
		await animation_player.animation_finished
		state = STATE.IDLE
		Messenger.MAGE_CASTING_FINISHED.emit()

func update_move_animation():
	if velocity.x == 0.0 and velocity.z == 0.0:
		if animation_player.current_animation != "idle":
			animation_player.play("idle")
	else:
		if animation_player.current_animation != "walking":
			animation_player.play("walking")
