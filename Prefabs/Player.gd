extends Node3D

@export var locked: bool = false

@onready var pivot_camera = $Head
@onready var animation_player = $AnimationPlayer
@onready var camera_3d = $Head/Camera3D
@onready var gpu_particles_3d = $GPUParticles3D

var sens: float = 0.2

var tween: Tween

func _ready():
	Messenger.PLAY_NOD_ANIM.connect(play_nod_animation)
	Messenger.GAME_OVER.connect(game_over)
	Messenger.WIN_HUD.connect(lock)
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event):
	if event is InputEventMouseMotion and not locked:
		rotate_y(deg_to_rad(-event.relative.x * sens))
		pivot_camera.rotate_x(deg_to_rad(event.relative.y * sens))
		pivot_camera.rotation.x = clamp(pivot_camera.rotation.x, deg_to_rad(-90), deg_to_rad(90))
		rotation.y = clamp(rotation.y, deg_to_rad(-100), deg_to_rad(100))

func game_over(_reason: String):
	lock()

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

func transform_into_puppet():
	tween = create_tween()
	tween.parallel().tween_property(self, "scale", Vector3(0.05, 0.05, 0.05), 0.5)
	tween.parallel().tween_property(camera_3d, "fov", 100, 0.5)
	gpu_particles_3d.emitting = true
