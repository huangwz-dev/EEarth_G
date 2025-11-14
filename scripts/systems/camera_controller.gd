extends Camera3D
## RTS Camera Controller - WASD movement, mouse wheel zoom, QE rotation

# Camera settings
@export var move_speed: float = 20.0
@export var zoom_speed: float = 2.0
@export var rotation_speed: float = 2.0
@export var edge_scroll_margin: int = 20
@export var enable_edge_scroll: bool = true

# Camera bounds
@export var min_zoom: float = 5.0
@export var max_zoom: float = 50.0

# Current camera state
var current_zoom: float = 20.0
var target_position: Vector3
var camera_angle: float = 45.0  # Degrees

func _ready():
	target_position = position
	print("RTS Camera initialized")
	print("Controls: WASD - Move, Mouse Wheel - Zoom, Q/E - Rotate")

func _process(delta):
	handle_keyboard_movement(delta)
	handle_edge_scrolling(delta)
	handle_zoom(delta)
	handle_rotation(delta)
	
	# Smooth camera movement
	position = position.lerp(target_position, 10.0 * delta)

func handle_keyboard_movement(delta):
	var direction = Vector3.ZERO
	
	# Get input direction
	if Input.is_action_pressed("move_camera_forward"):
		direction.z -= 1
	if Input.is_action_pressed("move_camera_backward"):
		direction.z += 1
	if Input.is_action_pressed("move_camera_left"):
		direction.x -= 1
	if Input.is_action_pressed("move_camera_right"):
		direction.x += 1
	
	# Apply movement
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		target_position += direction * move_speed * delta

func handle_edge_scrolling(delta):
	if not enable_edge_scroll:
		return
	
	var viewport_size = get_viewport().get_visible_rect().size
	var mouse_pos = get_viewport().get_mouse_position()
	var direction = Vector3.ZERO
	
	# Check edges
	if mouse_pos.x < edge_scroll_margin:
		direction.x -= 1
	elif mouse_pos.x > viewport_size.x - edge_scroll_margin:
		direction.x += 1
	
	if mouse_pos.y < edge_scroll_margin:
		direction.z -= 1
	elif mouse_pos.y > viewport_size.y - edge_scroll_margin:
		direction.z += 1
	
	# Apply edge scroll
	if direction != Vector3.ZERO:
		direction = direction.normalized()
		target_position += direction * move_speed * delta

func handle_zoom(delta):
	# Zoom with mouse wheel
	if Input.is_action_just_released("ui_page_up") or Input.is_mouse_button_pressed(MOUSE_BUTTON_WHEEL_UP):
		current_zoom -= zoom_speed
	if Input.is_action_just_released("ui_page_down") or Input.is_mouse_button_pressed(MOUSE_BUTTON_WHEEL_DOWN):
		current_zoom += zoom_speed
	
	# Clamp zoom
	current_zoom = clamp(current_zoom, min_zoom, max_zoom)
	
	# Apply zoom (for orthographic camera, adjust size)
	if projection == PROJECTION_ORTHOGONAL:
		size = lerp(size, current_zoom, 10.0 * delta)

func handle_rotation(delta):
	# Rotate with Q and E
	if Input.is_key_pressed(KEY_Q):
		camera_angle -= rotation_speed * 50 * delta
	if Input.is_key_pressed(KEY_E):
		camera_angle += rotation_speed * 50 * delta
	
	# Apply rotation (rotate around target point)
	# Note: For simplicity, we're just rotating the camera's Y axis
	rotation_degrees.y = lerp_angle(rotation_degrees.y, camera_angle, 10.0 * delta)

func _input(event):
	# Handle mouse wheel zoom more precisely
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			current_zoom -= zoom_speed
			current_zoom = clamp(current_zoom, min_zoom, max_zoom)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			current_zoom += zoom_speed
			current_zoom = clamp(current_zoom, min_zoom, max_zoom)
