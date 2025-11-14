# Empire Earth Remake (EEarth_G)

A modern remake of the classic RTS game Empire Earth, built with Godot Engine 4.3+

## Features

### Core Gameplay
- **World Map System**: Play on real-world geography instead of random maps
- **Enhanced Historical Units**: Expanded unit roster across all historical eras
- **Multiple Cultures**: Unique units, buildings, and bonuses for different civilizations
- **Wildlife System**: Animals, plants, fish that interact with the environment
- **Advanced Vehicles**: Ships, aircraft, tanks with realistic physics

### Technical Features
- Modern 3D graphics with PBR materials
- Dynamic lighting and weather systems
- Advanced physics simulation
- Large-scale battles with thousands of units
- Multiplayer support

## Project Structure

```
EEarth_G/
├── scenes/           # Godot scene files (.tscn)
│   ├── units/        # Unit scenes
│   ├── buildings/    # Building scenes
│   ├── ui/           # UI elements
│   └── world/        # World map scenes
├── scripts/          # GDScript files
│   ├── units/        # Unit logic
│   ├── buildings/    # Building logic
│   ├── managers/     # Game managers (economy, tech tree, etc.)
│   └── systems/      # Core systems (pathfinding, combat, etc.)
├── assets/           # Game assets
│   ├── models/       # 3D models (.glb, .gltf)
│   ├── textures/     # Textures and materials
│   ├── sounds/       # Sound effects
│   └── music/        # Background music
├── addons/           # Godot plugins/addons
├── data/             # Game data (JSON, CSV for units, techs, etc.)
└── docs/             # Documentation
```

## Required Plugins

### Essential (Install First)
1. **Terrain3D** - World terrain system
2. **RTS Camera** - Top-down camera controls
3. **Unit Selection System** - Multi-unit selection
4. Built-in Navigation3D - Pathfinding

### Recommended (Add Later)
- Fog of War system
- Minimap plugin
- Water shader
- LOD (Level of Detail) system
- Formation system

## Getting Started

1. Install Godot 4.3 or later
2. Open this project in Godot
3. Install required plugins from AssetLib
4. Open `scenes/world/main_world.tscn` to start

## Development Roadmap

### Phase 1: Core Systems
- [ ] World map terrain generation
- [ ] Basic camera controls
- [ ] Unit selection and movement
- [ ] Basic pathfinding

### Phase 2: Gameplay
- [ ] Resource gathering system
- [ ] Building construction
- [ ] Unit production
- [ ] Combat system

### Phase 3: Content
- [ ] Multiple civilizations
- [ ] Tech tree progression
- [ ] Historical units (all eras)
- [ ] Wildlife and environment

### Phase 4: Polish
- [ ] AI opponents
- [ ] Multiplayer
- [ ] Campaign mode
- [ ] Graphics optimization

## Technologies

- **Engine**: Godot 4.3+
- **Language**: GDScript (C++ for performance-critical parts)
- **Graphics**: Forward+ renderer
- **Physics**: Built-in Godot physics

## License

[To be determined]
