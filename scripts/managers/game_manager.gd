extends Node3D
## Main game manager - handles game state and initialization

# Resource tracking
var resources = {
	"food": 500,
	"wood": 300,
	"gold": 200,
	"stone": 100
}

# References to UI elements
@onready var food_label = $UI/ResourceDisplay/FoodLabel
@onready var wood_label = $UI/ResourceDisplay/WoodLabel
@onready var gold_label = $UI/ResourceDisplay/GoldLabel

# Selected units
var selected_units: Array = []

func _ready():
	print("Empire Earth Remake - Game Started!")
	update_resource_display()

func _process(_delta):
	# Update UI every frame
	update_resource_display()

func update_resource_display():
	if food_label:
		food_label.text = "Food: %d" % resources["food"]
	if wood_label:
		wood_label.text = "Wood: %d" % resources["wood"]
	if gold_label:
		gold_label.text = "Gold: %d" % resources["gold"]

func add_resource(type: String, amount: int):
	if type in resources:
		resources[type] += amount
		print("Added %d %s (Total: %d)" % [amount, type, resources[type]])

func remove_resource(type: String, amount: int) -> bool:
	if type in resources and resources[type] >= amount:
		resources[type] -= amount
		print("Removed %d %s (Remaining: %d)" % [amount, type, resources[type]])
		return true
	return false

func select_unit(unit):
	# Clear previous selection
	for u in selected_units:
		if u and is_instance_valid(u):
			u.deselect()
	
	selected_units.clear()
	
	# Select new unit
	if unit:
		selected_units.append(unit)
		unit.select()
		print("Selected unit: ", unit.name)

func add_to_selection(unit):
	if unit not in selected_units:
		selected_units.append(unit)
		unit.select()

func clear_selection():
	for unit in selected_units:
		if unit and is_instance_valid(unit):
			unit.deselect()
	selected_units.clear()

func move_selected_units(target_position: Vector3):
	for unit in selected_units:
		if unit and is_instance_valid(unit):
			unit.move_to(target_position)
