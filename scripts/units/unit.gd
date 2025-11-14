extends CharacterBody3D
class_name Unit
## Base unit class - handles movement, selection, and basic behavior
## This is the foundation for all units in the game (infantry, cavalry, ships, etc.)

# ============================================
# UNIT PROPERTIES (Visible in Inspector)
# ============================================
@export var unit_name: String = "Test Unit"  # Display name (e.g. "Spearman", "Archer")
@export var max_health: float = 100.0  # Maximum HP - unit dies when health reaches 0
@export var move_speed: float = 5.0  # Speed in meters/second - higher = faster walking
@export var attack_damage: float = 10.0  # Damage per hit - for future combat system
@export var attack_range: float = 2.0  # Attack distance in meters - melee = 2, ranged = 8+

# ============================================
# CURRENT STATE (Internal Variables)
# ============================================
var current_health: float  # Current HP value, decreases when taking damage
var is_selected: bool = false  # Is this unit selected by player? (shows green box)
var target_position: Vector3  # Where is this unit walking to? (X, Y, Z coordinates)
var is_moving: bool = false  # Is unit currently moving? false = standing still

# ============================================
# CHILD NODE REFERENCES
# ============================================
@onready var selection_indicator = $SelectionIndicator  # Green box that shows when selected
@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D  # For future pathfinding
@onready var area: Area3D = $Area3D  # For detecting mouse clicks on this unit

func _ready():
	# ============================================
	# INITIALIZATION (Called once when unit spawns)
	# ============================================
	
	# Set health to full when unit is created
	current_health = max_health
	
	# Unit starts at its spawn position (not moving yet)
	target_position = global_position
	
	# Setup navigation and click detection (deferred = wait 1 frame for scene to fully load)
	call_deferred("_setup_navigation")
	
	# Create the green selection box material (semi-transparent green)
	if selection_indicator:
		var material = StandardMaterial3D.new()
		material.albedo_color = Color(0, 1, 0, 0.5)  # Green color with 50% transparency
		material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA  # Enable transparency
		selection_indicator.material_override = material
	
	# Log to console that this unit was created successfully
	print("Unit created: ", unit_name)

func _setup_navigation():
	# ============================================
	# SETUP CONNECTIONS (Called after _ready)
	# ============================================
	
	# Setup NavigationAgent3D (for future pathfinding around obstacles)
	if nav_agent:
		nav_agent.velocity_computed.connect(_on_velocity_computed)  # Connect pathfinding signal
		nav_agent.path_desired_distance = 0.5  # How close to path points before moving to next
		nav_agent.target_desired_distance = 1.0  # How close to final target before stopping
	
	# Connect mouse click detection to the Area3D node
	# When player clicks on unit, _on_input_event() function is called
	if area:
		area.input_event.connect(_on_input_event)

func _physics_process(delta):
	# ============================================
	# MOVEMENT LOGIC (Called every frame, ~60 times per second)
	# ============================================
	
	if is_moving:
		# Calculate direction from current position to target position
		var direction = (target_position - global_position)
		direction.y = 0  # Keep movement on horizontal plane (don't fly up or sink down)
		
		# Check if unit has reached the destination
		if direction.length() < 0.5:  # Within 0.5 meters = close enough
			is_moving = false  # Stop moving
			velocity = Vector3.ZERO  # Set speed to zero
			print("%s reached destination" % unit_name)
			return  # Exit function, unit stands still now
		
		# Calculate movement velocity (direction × speed)
		direction = direction.normalized()  # Make direction vector length = 1.0
		velocity = direction * move_speed  # Apply speed (e.g., 5 m/s)
		
		# Rotate unit to face the direction it's walking
		if velocity.length() > 0.1:  # Only rotate if actually moving
			var target_rotation = atan2(velocity.x, velocity.z)  # Calculate angle
			rotation.y = lerp_angle(rotation.y, target_rotation, 10.0 * delta)  # Smooth rotation
		
		# Actually move the unit (built-in Godot physics)
		move_and_slide()

func _on_velocity_computed(safe_velocity: Vector3):
	# ============================================
	# NAVIGATION CALLBACK (For future pathfinding)
	# ============================================
	# This function is called by NavigationAgent3D when it computes a safe path
	# Currently not used, but will be useful when we add obstacle avoidance
	velocity = safe_velocity
	move_and_slide()
	
	# Rotate to face movement direction
	if velocity.length() > 0.1:
		var target_rotation = atan2(velocity.x, velocity.z)
		rotation.y = lerp_angle(rotation.y, target_rotation, 0.1)

# ============================================
# PUBLIC FUNCTIONS (Called by other scripts)
# ============================================

func move_to(target: Vector3):
	"""Tell this unit to move to a specific position
	Called by: game_manager.gd when player right-clicks
	"""
	target_position = target  # Store where to move
	target_position.y = 0  # Keep on ground level (no flying)
	is_moving = true  # Start the movement
	
	print("%s moving to: %s" % [unit_name, target_position])

func select():
	"""Mark this unit as selected (show green box)
	Called by: game_manager.gd when player left-clicks unit
	"""
	is_selected = true
	if selection_indicator:
		selection_indicator.visible = true  # Show green indicator
	print("%s selected" % unit_name)

func deselect():
	"""Mark this unit as deselected (hide green box)
	Called by: game_manager.gd when player selects different unit or clicks ground
	"""
	is_selected = false
	if selection_indicator:
		selection_indicator.visible = false  # Hide green indicator

func take_damage(amount: float):
	"""Reduce unit's health (for future combat system)
	Called by: Other units when they attack this unit
	"""
	current_health -= amount
	print("%s took %d damage (Health: %d/%d)" % [unit_name, amount, current_health, max_health])
	
	if current_health <= 0:
		die()  # Unit is destroyed

func die():
	"""Handle unit death - remove from game
	Called by: take_damage() when health reaches 0
	"""
	print("%s has been destroyed!" % unit_name)
	queue_free()  # Delete this unit from the scene

# ============================================
# SIGNAL HANDLERS (Respond to events)
# ============================================

func _on_input_event(_camera, event, _position, _normal, _shape_idx):
	"""Detect when player clicks on this unit
	Called by: Area3D when mouse interacts with unit
	Parameters: 
	  - event: Mouse button press/release data
	  - _camera, _position, _normal, _shape_idx: Click details (unused for now)
	"""
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:  # Left mouse button
			# Tell the game manager that this unit was clicked
			var world = get_tree().get_root().get_node_or_null("MainWorld")
			if world:
				world.select_unit(self)  # Pass this unit to be selected
