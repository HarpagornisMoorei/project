extends CharacterBody3D
@export var v = 10
@export var g = 9.81
@onready var globalPositionPlayer = playerPosition.globalPosition
@export var jump_impulse = 9.81
@onready var _camera_pivot := get_node("CameraPivot") as Node3D
@export_range(0.0, 1.0) var mouse_sensitivity =0.01
@export var tilt_limit = deg_to_rad(75)
@export var CursorVisible: bool  = false
@export var axis = Vector3(0,1,0)
@onready var t =5 ;
@onready var scene = SceneChange.currentScene

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		
		_camera_pivot.rotation.x -= event.relative.y * mouse_sensitivity
		
		# Prevent the camera from rotating too far up or down.
		_camera_pivot.rotation.x = clampf(_camera_pivot.rotation.x, -tilt_limit, tilt_limit)
		_camera_pivot.rotation.y += -event.relative.x * mouse_sensitivity
		

var target_velocity = Vector3(0,1,0)

func _ready() -> void:
	print("currentScene",scene)
	mouse_sensitivity =settingsVar.n #load sensitivity
	settingsVar.sensitivity.connect(_sensitivity)  #connect sensitivity signal
	healthSignal.dead.connect(_resetPosition)  #connect health signal
	print(globalPositionPlayer, "POSITION")
	position = playerPosition.globalPosition #load position
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	_camera_pivot.rotation_degrees =playerPosition.globalRotation
	$Pivot.rotation_degrees +=   playerPosition.globalRotation
	print("currentPose",playerPosition.savedPosition)
	
func _resetPosition(dead): #reset position if dead
	if dead == true:
		await get_tree().create_timer(1).timeout
		scene = SceneChange.currentScene #load last saved scene
		
		
		playerPosition.playerPosition.emit(playerPosition.savedPosition,playerPosition.savedRotation, true) #load last saved position
		
		
		SceneChange.ChangeScene.emit(scene,"change") #load last saved scene
		
func _sensitivity(n):
	mouse_sensitivity =n
	

func _input(event: InputEvent) -> void:
	if Input.is_action_pressed("nextDialogue"):
		dialogBox.nextDialog.emit()

	if Input.is_action_pressed("false"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		
	elif Input.is_action_pressed("Escape"):
		Input.mouse_mode  =Input.MOUSE_MODE_VISIBLE
		
		
	
func _physics_process(delta):
	
	var direction = Vector3(0,1,0) 

	
	

	if not is_on_floor(): # If in the air, fall towards the floor. Literally gravity
		target_velocity.y = target_velocity.y - (g * delta)
	
	# Moving the Character
	velocity = target_velocity
	
	if Input.is_action_pressed("move forward"):
		direction.z -= cos(_camera_pivot.rotation.y)
		direction.x -= sin(_camera_pivot.rotation.y) 
	if Input.is_action_pressed("move backward"):
		direction.z += cos(_camera_pivot.rotation.y)
		direction.x += sin(_camera_pivot.rotation.y)
	if Input.is_action_pressed("move left"):
		direction.z += sin(_camera_pivot.rotation.y)
		direction.x += -cos(_camera_pivot.rotation.y)
	if Input.is_action_pressed("move right"):
		direction.z -= sin(_camera_pivot.rotation.y)
		direction.x -= -cos(_camera_pivot.rotation.y)
	var ang = atan2(direction.x, direction.z)
	direction.normalized()
	
	print(direction)
	if direction == Vector3(0,1,0): 
		
		$Pivot.basis != transform.basis.rotated(axis, _camera_pivot.rotation.y)
		
	if direction != Vector3(0,1,0):
		var basisPlayer = transform.basis.rotated(Vector3(0,1,0) , ang)
		$Pivot.basis = lerp( $Pivot.basis, basisPlayer, delta *t)
		
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		target_velocity.y = jump_impulse
		dialogBox.dialogue.emit(["you jumped!", "congrats", "wow amazing!"])
		
		# We create a local variable to store the input direction.
		
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		
	target_velocity.x = direction.x * v
	target_velocity.z = direction.z * v
	print (position.y, "tranform")
	velocity = target_velocity
	
	move_and_slide()
