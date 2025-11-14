# Quick Start Guide

## 🎮 How to Run the Prototype

### Step 1: Install Godot
1. Download Godot 4.3+ from: https://godotengine.org/download
2. Extract and run Godot
3. No installation needed - it's portable!

### Step 2: Open the Project
1. Launch Godot
2. Click "Import"
3. Browse to this folder (`EEarth_G`)
4. Select `project.godot`
5. Click "Import & Edit"

### Step 3: Run the Game
1. Press **F5** (or click the Play button ▶️ in top-right)
2. If asked, set `scenes/world/main_world.tscn` as main scene
3. Game window opens!

---

## 🕹️ Controls

### Camera Controls:
- **W/A/S/D** - Move camera
- **Mouse Wheel** - Zoom in/out
- **Q/E** - Rotate camera (currently disabled in orthographic mode)
- **Mouse Edge** - Scroll by moving to screen edges

### Unit Controls:
- **Left Click** - Select unit (blue cube turns green)
- **Right Click** - Move selected unit to location
- **Click Ground** - Deselect all units

---

## 🎯 What You Can Do Right Now

1. ✅ **Move the camera** around the green ground
2. ✅ **Click on a blue cube** to select it (turns green)
3. ✅ **Right-click on ground** to move the selected unit
4. ✅ **Watch the unit walk** to that location
5. ✅ **Select different units** and move them around

---

## 🏗️ What's Been Built

### Completed Features:
- ✅ 3D world with ground plane
- ✅ RTS-style camera (WASD, zoom, edge scroll)
- ✅ 3 test units (blue cubes)
- ✅ Click to select units
- ✅ Right-click to move units
- ✅ Green selection indicator
- ✅ Basic pathfinding/navigation
- ✅ Resource display UI (placeholder numbers)

### File Structure:
```
scenes/
  world/
    main_world.tscn          # Main game scene
  units/
    test_unit.tscn           # Unit template

scripts/
  managers/
    game_manager.gd          # Core game logic
  systems/
    camera_controller.gd     # Camera controls
    selection_manager.gd     # Selection system
  units/
    unit.gd                  # Unit behavior
```

---

## 🐛 Troubleshooting

### Units won't move:
- Make sure you RIGHT-CLICK on the ground (not left-click)
- Check the console for "Move command to:" messages

### Can't select units:
- Make sure you're LEFT-CLICKING directly on the blue cube
- Camera might be too far - zoom in with mouse wheel

### Camera not moving:
- Check if Godot window has focus
- Try clicking in the game window first

### Errors on startup:
- Make sure you're using Godot 4.3 or newer (not Godot 3.x)
- Check the Output panel at bottom of Godot editor

---

## 🔍 Understanding the Code

### How Selection Works:
1. You click on a unit
2. `unit.gd` detects the click via `_input_event()`
3. It calls `game_manager.select_unit()`
4. Game manager clears old selection and selects new unit
5. Unit shows green indicator

### How Movement Works:
1. You right-click on ground
2. `selection_manager.gd` detects right-click
3. Raycast finds ground position
4. Calls `game_manager.move_selected_units()`
5. Each unit's `move_to()` function is called
6. NavigationAgent3D calculates path
7. Unit follows path in `_physics_process()`

### Key Classes:
- **Unit** (`unit.gd`) - Individual unit behavior
- **GameManager** (`game_manager.gd`) - Global game state
- **SelectionManager** (`selection_manager.gd`) - Handle clicks
- **CameraController** (`camera_controller.gd`) - Camera movement

---

## 🚀 Next Steps to Develop

### Easy Tasks (1-2 hours each):
1. **Add more units**: Duplicate TestUnit in scene tree
2. **Change colors**: Edit StandardMaterial3D in unit scene
3. **Adjust speeds**: Change `move_speed` in unit.gd
4. **Bigger world**: Change Ground plane size in main_world.tscn

### Medium Tasks (1 day each):
1. **Box selection**: Select multiple units with drag
2. **Unit health bars**: Show HP above units
3. **Different unit types**: Warrior, Archer, Worker
4. **Simple combat**: Units can attack each other

### Advanced Tasks (1 week each):
1. **Resource gathering**: Units collect food/wood
2. **Building construction**: Place buildings on map
3. **Tech tree**: Research upgrades
4. **AI opponent**: Computer player

---

## 📚 Learning Resources

### Godot Documentation:
- Official Docs: https://docs.godotengine.org/
- RTS Tutorial: Search "Godot RTS tutorial" on YouTube
- CharacterBody3D: For unit movement
- NavigationAgent3D: For pathfinding

### Recommended Videos:
- "Godot 4 RTS Game Tutorial" by various YouTubers
- "Making an RTS in Godot" series
- Godot official tutorials

---

## 💡 Tips for Development

1. **Test often**: Press F5 frequently to test changes
2. **Use print()**: Add `print("debug message")` to see what's happening
3. **Check console**: Watch Output panel for errors and prints
4. **Save scenes**: Ctrl+S to save your work
5. **Experiment**: Change numbers and see what happens!

---

## 🎨 Customization Ideas

### Make it YOUR game:
- Change unit colors (edit materials)
- Add more units to the scene
- Adjust camera speed and zoom
- Change ground color/size
- Add obstacles (cubes as rocks/trees)
- Implement formations
- Add sound effects
- Create custom 3D models (replace cubes)

---

## ❓ Questions?

The code is well-commented. Read through:
1. `scripts/units/unit.gd` - Understand how units work
2. `scripts/managers/game_manager.gd` - See game state management
3. `scripts/systems/camera_controller.gd` - Learn camera control

Experiment and have fun! This is just the beginning! 🚀
