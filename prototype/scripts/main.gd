extends Node3D

const WORLD_SIZE := 20
const MOVE_SPEED := 10.0
const LOOK_SENSITIVITY := 0.004
const MIN_ZOOM := 5.0
const MAX_ZOOM := 32.0

@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera: Camera3D = $CameraPivot/Camera3D

var rotating_camera := false


func _ready() -> void:
	_build_world()
	camera_pivot.position = Vector3(0.0, 1.0, 0.0)
	camera_pivot.rotation.x = deg_to_rad(-28.0)


func _process(delta: float) -> void:
	var input_dir := Vector3.ZERO
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		input_dir.z -= 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		input_dir.z += 1.0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		input_dir.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		input_dir.x += 1.0
	if Input.is_key_pressed(KEY_E):
		input_dir.y += 1.0
	if Input.is_key_pressed(KEY_Q):
		input_dir.y -= 1.0

	if input_dir.length_squared() > 0.0:
		input_dir = input_dir.normalized()
		var forward := -camera_pivot.global_basis.z
		var right := camera_pivot.global_basis.x
		forward.y = 0.0
		right.y = 0.0
		var movement := right * input_dir.x + forward * input_dir.z
		movement.y += input_dir.y
		camera_pivot.position += movement.normalized() * MOVE_SPEED * delta


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			rotating_camera = event.pressed
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED if rotating_camera else Input.MOUSE_MODE_VISIBLE
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_UP:
			camera.position.z = max(MIN_ZOOM, camera.position.z - 1.5)
		elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			camera.position.z = min(MAX_ZOOM, camera.position.z + 1.5)

	if event is InputEventMouseMotion and rotating_camera:
		camera_pivot.rotate_y(-event.relative.x * LOOK_SENSITIVITY)
		camera_pivot.rotate_object_local(Vector3.RIGHT, -event.relative.y * LOOK_SENSITIVITY)
		camera_pivot.rotation.x = clamp(camera_pivot.rotation.x, deg_to_rad(-80.0), deg_to_rad(15.0))


func _build_world() -> void:
	var ground := MeshInstance3D.new()
	var ground_mesh := PlaneMesh.new()
	ground_mesh.size = Vector2(WORLD_SIZE, WORLD_SIZE)
	ground.mesh = ground_mesh
	ground.position.y = -0.51
	ground.material_override = _make_material(Color(0.27, 0.48, 0.25))
	add_child(ground)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-55.0, -35.0, 0.0)
	sun.light_energy = 1.2
	add_child(sun)

	var environment := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	env.sky = Sky.new()
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.62, 0.70, 0.82)
	env.ambient_light_energy = 0.7
	environment.environment = env
	add_child(environment)

	# A few sample blocks make the block-based direction visible immediately.
	_add_block(Vector3(-2.0, 0.0, -2.0), Color(0.38, 0.62, 0.29))
	_add_block(Vector3(-1.0, 0.0, -2.0), Color(0.38, 0.62, 0.29))
	_add_block(Vector3(-2.0, 1.0, -2.0), Color(0.38, 0.62, 0.29))
	_add_block(Vector3(2.0, 0.0, 1.0), Color(0.55, 0.43, 0.28))


func _add_block(block_position: Vector3, block_color: Color) -> void:
	var block := MeshInstance3D.new()
	var block_mesh := BoxMesh.new()
	block_mesh.size = Vector3.ONE
	block.mesh = block_mesh
	block.position = block_position
	block.material_override = _make_material(block_color)
	add_child(block)


func _make_material(material_color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = material_color
	return material
