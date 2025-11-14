extends Node
## Handles unit selection - click selection, box selection, etc.

signal unit_selected(unit)
signal units_selected(units: Array)
signal selection_cleared()

var selected_units: Array = []
var is_box_selecting: bool = false
var box_start_position: Vector2
var box_end_position: Vector2

# Reference to game manager
var game_manager

func _ready():
	# Get game manager reference
	await get_tree().process_frame
	game_manager = get_tree().get_root().get_node_or_null("MainWorld")

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				# Start box selection
				box_start_position = event.position
				is_box_selecting = true
			else:
				# End box selection
				if is_box_selecting:
					box_end_position = event.position
					perform_box_selection()
					is_box_selecting = false
		
		elif event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			# Right click - move selected units
			move_selected_units_to_mouse()

func perform_box_selection():
	"""Select all units within the box"""
	# For now, just perform a single click selection
	# Box selection requires more complex raycasting
	perform_click_selection(box_start_position)

func perform_click_selection(mouse_pos: Vector2):
	"""Select unit under mouse cursor"""
	var camera = get_viewport().get_camera_3d()
	if not camera:
		return
	
	var from = camera.project_ray_origin(mouse_pos)
	var to = from + camera.project_ray_normal(mouse_pos) * 1000
	
	var space_state = camera.get_world_3d().direct_space_state
	var query = PhysicsRayQueryParameters3D.create(from, to)
	query.collide_with_areas = false
	query.collide_with_bodies = true
	
	var result = space_state.intersect_ray(query)
	
	if result:
		var collider = result.collider
		# Check if we clicked on a unit
		if collider and collider.is_in_group("units"):
			if game_manager:
				game_manager.select_unit(collider)
			emit_signal("unit_selected", collider)
		else:
			# Clicked on ground - clear selection
			if game_manager:
				game_manager.clear_selection()
			emit_signal("selection_cleared")

func move_selected_units_to_mouse():
	"""Move selected units to right-click position"""
	var camera = get_viewport().get_camera_3d()
	if not camera:
		return
	
	var mouse_pos = get_viewport().get_mouse_position()
	var from = camera.project_ray_origin(mouse_pos)
	var to = from + camera.project_ray_normal(mouse_pos) * 1000
	
	var space_state = camera.get_world_3d().direct_space_state
	var query = PhysicsRayQueryParameters3D.create(from, to)
	
	var result = space_state.intersect_ray(query)
	
	if result:
		var target_position = result.position
		if game_manager:
			game_manager.move_selected_units(target_position)
		print("Move command to: ", target_position)
