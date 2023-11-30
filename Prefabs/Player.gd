extends Node3D

@onready var pivot_camera = $Head

var sens: float = 0.2
var locked: bool = false

func _ready():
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
