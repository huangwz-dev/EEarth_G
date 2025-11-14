# Troubleshooting Guide

## Issue: Units Won't Walk/Move

### Fix Applied:
The navigation system was too complex for the initial prototype. I've simplified the movement to direct movement without NavigationAgent3D dependency.

### What Changed:
1. **Simplified movement** - Units now move directly toward target position
2. **Fixed collision detection** - Added Area3D for better click detection
3. **Removed navigation dependency** - Will add proper pathfinding later

### How Movement Works Now:
1. Right-click on ground
2. Unit gets target position
3. Unit moves directly toward target in straight line
4. Unit stops when close enough (0.5 units distance)

### If Units Still Don't Move:

**Check 1: Are you right-clicking?**
- LEFT CLICK = Select unit
- RIGHT CLICK = Move unit
- Must select unit first (left-click), THEN right-click to move

**Check 2: Is unit selected?**
- Selected unit should have green box under it
- If no green box, unit isn't selected

**Check 3: Check the console output**
- Look at bottom of Godot editor (Output tab)
- Should see: "TestUnit moving to: (x, y, z)"
- Should see: "Move command to: (x, y, z)"

**Check 4: Unit might be moving too slow**
- Open `scripts/units/unit.gd`
- Change `move_speed: float = 5.0` to `move_speed: float = 15.0`

**Check 5: Camera might be wrong angle**
- Try zooming out with mouse wheel
- Move camera with WASD to see units better

---

## Issue: Can't Select Units

### Fix:
1. Make sure you're clicking directly on the blue cube
2. Units now have Area3D for better click detection

### Debugging:
- Open `scripts/units/unit.gd`
- Look for this line: `print("%s selected" % unit_name)`
- If this prints but no green box appears, selection indicator is broken

---

## Issue: Units Selected But Won't Move

### Check:
1. Are you RIGHT-CLICKING on the ground? (not left-clicking)
2. Check console for "Move command to:" message
3. Check console for "TestUnit moving to:" message

### If messages appear but unit doesn't move:
- Unit might be stuck
- Try selecting a different unit
- Try clicking closer to the unit

---

## Issue: Can't See Units

### Solutions:
1. **Zoom out**: Mouse wheel to zoom out
2. **Move camera**: Use WASD to look around
3. **Units might be below ground**: 
   - Open `scenes/world/main_world.tscn`
   - Check unit Y positions (should be 0 or higher)

---

## Issue: Game Won't Start

### Common Causes:

**"Scene not found" error:**
- Press F5 again
- Select `scenes/world/main_world.tscn` when prompted
- Click "Select Current" button

**"Script error" red text:**
- Read the error message
- Usually a typo in script
- Check line number mentioned in error

**Black screen:**
- Camera might be in wrong position
- DirectionalLight might be off
- Wait 2-3 seconds for scene to load

---

## Quick Fixes

### Reset Everything:
1. Close Godot
2. Delete `.godot/` folder
3. Reopen project
4. Press F5 to run

### Test Step by Step:
1. Run game (F5)
2. Move camera with WASD - Does it work? ✓
3. Click on blue cube - Does it turn green? ✓
4. Right-click on ground near unit - Does it move? ✓

---

## Known Limitations (Will Fix Later)

- ❌ No pathfinding around obstacles yet (units walk through everything)
- ❌ No box selection (can only select one unit at a time)
- ❌ Units don't avoid each other (they walk through each other)
- ❌ No formation movement
- ❌ Can't queue movement commands

These are NORMAL for a prototype! We'll add them later.

---

## Debug Mode

### Enable More Logging:
Add this to `game_manager.gd` in `_ready()`:

```gdscript
func _ready():
	print("=== GAME STARTED ===")
	print("Resources:", resources)
	print("Selected units:", selected_units)
	update_resource_display()
```

### Check What's Happening:
Watch the Output panel (bottom of Godot) for these messages:
- "Empire Earth Remake - Game Started!" ← Game loaded
- "Unit created: Test Unit" ← Units spawned
- "RTS Camera initialized" ← Camera works
- "TestUnit selected" ← Selection works
- "Move command to: Vector3(...)" ← Right-click detected
- "TestUnit moving to: Vector3(...)" ← Unit got command
- "TestUnit reached destination" ← Unit arrived

If you don't see these messages, something is broken at that step.

---

## Still Broken?

### Report the Issue:
1. What did you do? (clicked left? right? pressed key?)
2. What happened? (nothing? error? wrong behavior?)
3. What did you expect to happen?
4. What does the console say? (copy/paste error messages)

### Common Godot Version Issues:
- **Using Godot 3.x?** This project needs Godot 4.3+
- **Using Godot 4.0-4.2?** Some features might not work, upgrade to 4.3
