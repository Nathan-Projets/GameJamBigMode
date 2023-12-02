extends Node3D

@onready var pivot_camera = $Head
@onready var animation_player = $AnimationPlayer

var sens: float = 0.2
@export var locked: bool = false

func _ready():
	Messenger.PLAY_NOD_ANIM.connect(play_nod_animation)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event):
	if event is InputEventMouseMotion and not locked:
		rotate_y(deg_to_rad(-event.relative.x * sens))
		pivot_camera.rotate_x(deg_to_rad(event.relative.y * sens))
		pivot_camera.rotation.x = clamp(pivot_camera.rotation.x, deg_to_rad(-90), deg_to_rad(90))
		rotation.y = clamp(rotation.y, deg_to_rad(-100), deg_to_rad(100))

func _process(_delta):
	if (Input.is_action_just_pressed("ui_cancel")):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if(Input.is_action_just_pressed("ui_accept")):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func lock():
	locked = true

func unlock():
	locked = false
	
func play_nod_animation(yesOrNo):
	if yesOrNo == "yes":
		if !animation_player.is_playing():
			animation_player.play("Yes_nod")
	else:
		if !animation_player.is_playing():
			animation_player.play("No_nod_2")
