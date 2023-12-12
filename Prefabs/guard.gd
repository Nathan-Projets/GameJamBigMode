extends CharacterBody3D

enum STATE {
	IDLE,
	ARMY_COUP
}

@export var speed_move: float = 5

@onready var animation_player = $AnimationPlayer
@onready var visuals = $Visuals

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

var skeleton_3d: Skeleton3D
var id_head_bone: int
var state: STATE = STATE.IDLE
var target: Vector3 = Vector3.ZERO

var tween: Tween

func _ready():
	idle()
	skeleton_3d = get_node("Visuals/cat+anims/Armature_walking_skin/Skeleton3D")
	id_head_bone = skeleton_3d.find_bone("mixamorig_Head")
	Messenger.GUARD_ARRIVED.connect(idle)

func _process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	move_and_slide()
	
	match state:
		STATE.IDLE:
			pass
		STATE.ARMY_COUP:
			move_forward()

func army_coup(target_position: Vector3):
	state = STATE.ARMY_COUP
	animation_player.play("walking")
	target = target_position

func idle():
	velocity.x = 0.0
	velocity.z = 0.0
	state = STATE.IDLE
	animation_player.play("idle")

func move_forward():
	var dir = (target - global_transform.origin).normalized()
	if target.distance_squared_to(global_transform.origin) < 10.0:
		velocity.x = 0.0
		velocity.z = 0.0
		Messenger.GUARD_ARRIVED.emit()
		return
	
	if dir:
		velocity.x = dir.x * speed_move
		velocity.z = dir.z * speed_move
	
	move_and_slide()

func look(target_position: Vector3):
	var dir = (target_position - global_transform.origin).normalized()
	var angle = Vector3(1, 0, 0).dot(dir)
	
	tween = create_tween()
	tween.tween_property(visuals, "rotation:y", angle, 0.4)
