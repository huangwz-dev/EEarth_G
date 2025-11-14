# Required Plugins & Installation Guide

## 🎯 Plugin Installation Priority

### Phase 0 (Now - Testing): ✅ BUILT-IN ONLY
- No plugins needed yet
- Use what we already created
- Focus on testing prototype

### Phase 1 (Week 3-4): Essential Plugins
1. **Terrain3D** ⭐ (Most important!)
2. **RTS Camera** (if custom camera isn't good enough)
3. **Unit Selection System** (for box selection)

### Phase 2 (Month 2-3): Gameplay Plugins
4. **Flow Field Pathfinding**
5. **Fog of War**
6. **Minimap**

### Phase 3 (Month 4-6): Polish & Optimization
7. **LOD System**
8. **Object Pooling**
9. **Water Shader**

---

## 📦 Essential RTS Plugins

### 1. Terrain3D ⭐⭐⭐ (HIGHEST PRIORITY)
**Purpose**: Create realistic world terrain with heightmaps  
**Why Essential**: Core feature - your game needs real-world maps  
**GitHub**: https://github.com/TokisanGames/Terrain3D  

**Features**:
- Import real Earth heightmaps (NASA data)
- Multiple texture layers (grass, sand, snow transitions)
- Huge maps (100km+)
- Performance optimized
- Sculpting tools

**Installation**:
```
Method 1 (Easiest):
1. Open Godot → AssetLib tab
2. Search "Terrain3D"
3. Download & Install
4. Enable in Project Settings → Plugins

Method 2 (Latest version):
1. Visit: https://github.com/TokisanGames/Terrain3D
2. Download latest release
3. Extract to addons/terrain_3d/
4. Restart Godot
5. Enable in Project Settings → Plugins
```

**When to Install**: Week 3-4 (after basic prototype works)

---

### 2. RTS Camera Controller
**Purpose**: Professional RTS-style camera controls  
**Priority**: Medium (we already have basic camera)  
**Search**: "godot rts camera" on GitHub  

**Features Needed**:
- WASD movement ✅ (already have)
- Edge scrolling ✅ (already have)
- Mouse wheel zoom ✅ (already have)
- Q/E rotation
- Height limits
- Smooth interpolation

**Options**:
- Search GitHub: "godot 4 rts camera"
- Or keep using our custom `camera_controller.gd`

**When to Install**: Only if you need better camera features

---

### 3. Unit Selection System
**Purpose**: Advanced multi-unit selection  
**Priority**: High (for selecting armies)  
**Search**: "godot unit selection" or "godot rts selection"  

**Features**:
- Drag-box selection (select multiple units)
- Shift-click to add/remove from selection
- Double-click to select all units of same type
- Control groups (Ctrl+1, Ctrl+2, etc.)
- Selection circles/indicators

**Current Status**: ✅ We have basic single-unit selection  
**When to Install**: Week 2-3 (when you need to command armies)

---

### 4. Flow Field Pathfinding
**Purpose**: Handle hundreds/thousands of units efficiently  
**Priority**: Medium-High (for large battles)  
**Search**: "godot flow field" or "godot rts pathfinding"  

**Why Better than A***:
- A* = Good for 10-50 units
- Flow Field = Good for 100-1000+ units
- Units don't cluster or get stuck
- More realistic army movement

**Built-in Alternative**: NavigationServer3D (good for 50-100 units)  
**When to Install**: Month 2-3 (when battles get big)

---

### 5. Fog of War System
**Purpose**: Hide unexplored areas and enemy units  
**Priority**: Medium (standard RTS feature)  
**Search**: "godot fog of war" or "godot rts fog"  

**Features**:
- Black = Never explored
- Gray = Explored but no vision
- Full color = Current vision
- Update in real-time

**When to Install**: Month 2 (after AI opponent added)

---

## 🌍 Graphics & World Plugins

### 6. Zylann's HTerrain (Alternative to Terrain3D)
**Purpose**: Another excellent terrain system  
**GitHub**: https://github.com/Zylann/godot_heightmap_plugin  

**Features**:
- Built-in sculpting tools
- Texture painting
- Grass and detail system
- Import heightmaps

**Choose**: Terrain3D OR HTerrain (not both)  
**Recommendation**: Use Terrain3D (more modern, better for Godot 4)

---

### 7. Water Shader
**Purpose**: Realistic oceans, rivers, lakes  
**Priority**: Medium (for world map realism)  
**Search**: Godot AssetLib → "Water"  

**Options**:
- "Realistic Water Shader" (Asset Library)
- Search GitHub: "godot 4 water shader"
- Many free water shaders available

**Features Needed**:
- Reflections
- Waves
- Foam
- Transparency

**When to Install**: Month 3-4 (after terrain is done)

---

## 🎮 UI & Management Plugins

### 8. Minimap Plugin
**Purpose**: Show world overview with units/buildings  
**Priority**: High (essential RTS feature)  
**Search**: "godot minimap" or "godot rts minimap"  

**Features**:
- Real-time unit positions
- Building icons
- Explored/unexplored areas
- Click to navigate camera

**When to Install**: Month 2 (after terrain added)

---

### 9. Phantom Camera
**Purpose**: Advanced camera system  
**Priority**: Low (nice to have)  
**GitHub**: Search "Phantom Camera godot"  

**Features**:
- Multiple camera modes
- Smooth transitions
- Cinematic camera paths
- Camera shake

**When to Install**: Month 5-6 (for campaign cinematics)

---

## ⚡ Optimization Plugins (IMPORTANT FOR RTS!)

### 10. LOD (Level of Detail) System
**Purpose**: Reduce visual detail of distant objects  
**Priority**: HIGH (critical for performance)  
**Built-in**: Godot has LOD3D node  

**How it Works**:
- Close units: High-detail 3D models
- Medium distance: Medium-detail models
- Far distance: Low-detail or 2D sprites
- Very far: Just dots on minimap

**When to Install**: Month 3-4 (when you have 200+ units)

---

### 11. Object Pooling
**Purpose**: Reuse objects instead of creating/destroying  
**Priority**: HIGH (huge performance boost)  
**Search**: "godot object pool" or build custom  

**Use Cases**:
- Projectiles (arrows, bullets, cannonballs)
- Visual effects (explosions, smoke)
- Sounds
- UI elements

**When to Install**: Month 2-3 (when adding combat)

---

## 🎁 Nice to Have Plugins

### 12. Dialogue System
**Purpose**: Conversations, mission briefings  
**Priority**: Low (for campaign mode)  
**When**: Month 6+ (campaign development)

### 13. Quest System
**Purpose**: Mission objectives, achievements  
**Priority**: Low (for campaign mode)  
**When**: Month 6+ (campaign development)

### 14. Advanced Audio Manager
**Purpose**: 3D sound positioning, music mixing  
**Priority**: Medium  
**When**: Month 4-5 (polish phase)

### 15. Save/Load System
**Priority**: Medium-High  
**When**: Month 3-4 (when players want to save games)

---

## 📥 Installation Instructions

### Method 1: AssetLib (Easiest - Recommended)
1. Open Godot Editor
2. Click **AssetLib** tab at top
3. Search for plugin name
4. Click **Download** → **Install**
5. Enable in **Project → Project Settings → Plugins**
6. Restart Godot if needed

### Method 2: GitHub (Latest Versions)
1. Find plugin repository on GitHub
2. Download ZIP or `git clone`
3. Extract to `addons/plugin_name/`
4. Restart Godot
5. Enable in **Project Settings → Plugins**

### Method 3: Manual Copy
1. Download plugin files
2. Copy to `res://addons/`
3. Ensure folder structure: `addons/plugin_name/plugin.cfg`
4. Enable in Project Settings

---

## ⚠️ Plugin Compatibility & Tips

### Godot Version Requirements:
- ✅ **Godot 4.3+** (Your version)
- ❌ **Godot 3.x plugins** won't work
- ⚠️ Always check plugin's supported Godot version

### Reality Check:
- ⚠️ Some plugins might not exist with exact names
- ⚠️ Search for variations (e.g., "rts camera" OR "strategy camera")
- ⚠️ You may need to modify plugins for your specific needs
- ⚠️ Some features you'll build yourself

### Troubleshooting:
**Plugin Not Showing:**
- Check folder is in `addons/`
- Look for `plugin.cfg` file
- Restart Godot

**Plugin Errors:**
- Check Godot version compatibility
- Read error messages in Output panel
- Check plugin documentation

**Conflicts:**
- Disable plugins one by one to find conflict
- Check if plugins modify same systems

---

## 🗓️ Recommended Installation Timeline

### Week 1-2 (Now): NO PLUGINS ✅
- Test basic prototype
- Use built-in features only

### Week 3-4: Install Terrain3D
- Create real world terrain
- Test with units on terrain

### Month 2: Add Gameplay Plugins
- Unit Selection System
- Flow Field Pathfinding (if needed)

### Month 3: Add Polish Plugins
- Minimap
- Fog of War
- Water Shader

### Month 4: Add Optimization
- LOD System
- Object Pooling

### Month 5+: Add Nice-to-Haves
- Dialogue, Quest systems
- Audio manager
- Campaign tools

---

## 🎯 Summary: Must-Have vs Nice-to-Have

### MUST HAVE (Can't make RTS without these):
1. ⭐⭐⭐ **Terrain3D** - Core feature
2. ⭐⭐ **Flow Field Pathfinding** - For large armies
3. ⭐⭐ **Unit Selection System** - For RTS gameplay
4. ⭐⭐ **LOD System** - For performance
5. ⭐⭐ **Object Pooling** - For performance

### SHOULD HAVE (Standard RTS features):
6. ⭐ **Minimap** - Expected in RTS
7. ⭐ **Fog of War** - Expected in RTS
8. ⭐ **Water Shader** - Makes world beautiful
9. ⭐ **Save/Load System** - Players expect this

### NICE TO HAVE (Polish features):
10. Dialogue System
11. Quest System
12. Advanced Audio
13. Phantom Camera
14. Formation System

---

## 📚 Where to Find Plugins

### Official Sources:
- **Godot AssetLib**: https://godotengine.org/asset-library/asset
- **GitHub**: Search "godot 4 [feature] plugin"
- **Godot Forums**: https://forum.godotengine.org/
- **Godot Discord**: Active community

### Search Keywords:
- "godot 4 rts plugin"
- "godot 4 terrain"
- "godot 4 strategy game"
- "godot 4 pathfinding"
- "[specific feature] godot 4"

---

## 💡 Creating Custom Plugins

If a plugin doesn't exist, you can create your own:

1. Create folder: `addons/your_plugin/`
2. Add `plugin.cfg`:
```ini
[plugin]
name="Your Plugin"
description="Description"
author="Your Name"
version="1.0"
script="plugin.gd"
```
3. Create `plugin.gd` with `EditorPlugin` class
4. Enable in Project Settings

---

## ✅ Current Status

**Installed:** None yet (using built-in features) ✅  
**Next to Install:** Terrain3D (Week 3-4)  
**Priority Order:** Terrain3D → Selection → Pathfinding → Minimap

**Your prototype works without any plugins!** This is good - means the project is solid.

## Installation Steps

### Method 1: AssetLib (Easiest)
1. Open Godot Editor
2. Click "AssetLib" tab at top
3. Search for plugin name
4. Click "Download" → "Install"
5. Enable in Project → Project Settings → Plugins

### Method 2: GitHub (Most Plugins)
1. Find plugin repository on GitHub
2. Download ZIP or `git clone`
3. Extract to `addons/plugin_name/`
4. Restart Godot
5. Enable in Project Settings → Plugins

### Method 3: Manual Copy
1. Download plugin files
2. Copy to `res://addons/`
3. Ensure folder structure is correct
4. Enable in Project Settings

## Plugin Compatibility

**Godot Version**: 4.3+
Most plugins need to be compatible with Godot 4.x (not Godot 3.x)

**Check Compatibility**:
- Read plugin's README
- Check "Supported Godot version"
- Test in empty project first

## Troubleshooting

**Plugin Not Showing**:
- Check folder is in `addons/`
- Check for `plugin.cfg` file
- Restart Godot

**Plugin Errors**:
- Check Godot version compatibility
- Read error messages in Output panel
- Check plugin documentation

**Conflicts**:
- Disable plugins one by one
- Check if plugins modify same nodes
- Report issues to plugin authors

## Creating Custom Plugins

If a plugin doesn't exist, you can create your own:

1. Create folder: `addons/your_plugin/`
2. Add `plugin.cfg`:
```ini
[plugin]
name="Your Plugin"
description="Description"
author="Your Name"
version="1.0"
script="plugin.gd"
```
3. Create `plugin.gd` with EditorPlugin class
4. Enable in Project Settings

## Next Steps

1. Install Terrain3D first (most important)
2. Test terrain creation
3. Install RTS Camera
4. Install Unit Selection
5. Build prototype with these 3 plugins
6. Add more plugins as needed
