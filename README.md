# GANGSTER: NEW YORK — Open-World Sandbox

Offline-first 3D Android action sandbox built with Godot 4.5.1+ and the GL Compatibility renderer. All prototype geometry is generated with built-in Godot meshes; no proprietary assets are required.

## Version 0.3.0 — Open-world systems branch

### Existing playable foundation
- Third-person character and hitscan combat
- Procedural street, warehouse, safehouse and city blocks
- Guard chase/melee AI and Mission 01: The Stolen Package
- Android touch HUD and smartphone panel
- Basic drivable car interaction

### Added in this branch
- Ambient traffic cars that circulate through the starter district
- Wanted heat that decays over time and displays a five-star level
- Police dispatch units that pursue and can damage the player
- Lightweight minimap overlay tracking the player
- Desktop mouse camera orbit/zoom and Shift sprint
- OpenWorldDirector autoload separates simulation systems from mission scene code

## Controls
Desktop: WASD/arrows move, Shift sprint, right mouse button capture + mouse orbit, wheel zoom, E/Space interact, on-screen FIRE/ACTION buttons.
Android: on-screen movement and action controls.

## Run
Open project.godot in Godot 4.5.1 or newer and run scenes/main.tscn.
Android export uses export_presets.cfg; install matching Godot export templates and Android SDK first.

## Performance notes
This is a graybox vertical slice, not a finished commercial open world. Traffic and police counts are deliberately capped. The current city remains a fixed generated district; chunk streaming, navmesh traffic routing, full vehicle physics, save/load, audio and interiors are future milestones. Validate on target Android hardware before setting a performance guarantee.

## Architecture
- scripts/main.gd: mission scene, city generation and starter vehicle
- scripts/player.gd: player movement, camera and combat
- scripts/enemy.gd: hostile guard AI
- scripts/open_world_director.gd: traffic, wanted level, police dispatch and minimap
- scripts/traffic_car.gd: ambient traffic actor
- scripts/police_unit.gd: pursuit actor
- scripts/minimap.gd: player tracking map overlay

## License
See LICENSE. Original procedural prototype code; do not add third-party copyrighted game assets.
