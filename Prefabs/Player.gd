extends CharacterBody3D


@export var speed: float = 12.0
@export var gravity: float = 75.0
@export var jump_impulse: float = 18.0
@export var angular_acceleration: float = 10
@export var camera_fps: bool = false

var sens_horizontal: float = 0.2

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _input(event):
	if event is InputEventMouseMotion:
		if !camera_fps :
			rotate_y(deg_to_rad(-event.relative.x * sens_horizontal))
			$CameraPivot.rotate_x(deg_to_rad(-event.relative.y * sens_horizontal))
			$CameraPivot.rotation.x = clamp($CameraPivot.rotation.x, deg_to_rad(-90), deg_to_rad(45))
		else:
			rotate_y(deg_to_rad(-event.relative.x * sens_horizontal))
			$CameraPivot/FPSPivot.rotate_x(deg_to_rad(-event.relative.y * sens_horizontal))
			$CameraPivot/FPSPivot.rotation.x = clamp($CameraPivot/FPSPivot.rotation.x, deg_to_rad(-90), deg_to_rad(90))

func _physics_process(delta):
	# for debug purpose only
	if (Input.is_action_just_pressed("ui_cancel")):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if (Input.is_action_just_pressed("switch_camera")):
		toggle_camera_mode()
	
	update_movements(delta)


func update_movements(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta
		
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_impulse
		
	var input_dir = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()

	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
		
	if direction != Vector3.ZERO:
		$Pivot.look_at(position + direction)

	move_and_slide()

func toggle_camera_mode():
	camera_fps = !camera_fps
	toggle_visibility()
	if camera_fps :
		$CameraPivot/SpringArm3D/CameraTPS.current = false
		$CameraPivot/FPSPivot/CameraFPS.current = true
	else:
		$CameraPivot/SpringArm3D/CameraTPS.current = true
		$CameraPivot/FPSPivot/CameraFPS.current = false

func toggle_visibility():
	$Pivot/CharacterMesh.transparency = int(camera_fps)
	$Pivot/Glasses.transparency = int(camera_fps)
