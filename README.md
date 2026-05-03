# Ashfork

Ashfork is a Fallout 2 spiritual successor built in Godot 4.4. This README stays short for agents.

## Current state

- 3D prototype with a centered pointy-top hex grid on the x-z floor plane
- Grid is `100 x 150`, with `1 ft` hex sides and `1 in` black strokes
- Hex Tile Inspector mode focuses the cell under the cursor and shows the hex plus occupant list
- Startup loads [maps/default.ashmap.json](/home/chj/projects/ashfork/maps/default.ashmap.json), currently a one-PC map
- PC, NPC, long wall, medium wall, short wall, and obstacle archetypes are paintable hex occupants backed by an object visual library
- `'` cycles game modes: Hex Tile Inspector -> Interact -> Paint
- Interact mode uses `LMB` on a painted object to open a cursor menu; `Rotate` turns the object clockwise once and `Move` starts PC/NPC destination targeting
- Move targeting previews a yellow hex-center path around walls/obstacles, then animates at `3 mph` (`4.4 ft/sec`)
- `Ctrl + LMB` paints the selected brush onto the focused hex while in paint mode
- `,` and `.` cycle the brush palette while in paint mode
- `U` and `O` rotate the active paint placement through six hex-relative orientations
- `Ctrl + M` opens the map menu for New, Save, and Load
- Runtime map saves are JSON files under Godot's `user://maps` folder
- Paint preview stays locked to the focused hex and renders the pending object at 50% alpha with a yellow outline and orientation arrow
- `;` toggles the debug launcher in the bottom-left
- Debug launcher buttons toggle separate `CAM`, `MODE`, `WRLD`, and `CTRL` windows
- Camera starts at `15 ft`, pans with right-drag, and uses `Shift` for half-speed pan
- `+` / `-` adjust angle, `[` / `]` adjust height; `ESC` closes open UI before quitting

## Important scripts

- [src/app/main.gd](/home/chj/projects/ashfork/src/app/main.gd): scene orchestration, input, interaction, painting, overlay wiring
- [src/modes/game_mode_controller.gd](/home/chj/projects/ashfork/src/modes/game_mode_controller.gd): ordered inspector/interact/paint mode cycling
- [src/debug/debug_overlay.gd](/home/chj/projects/ashfork/src/debug/debug_overlay.gd): semicolon debug launcher and togglable windows
- [src/debug/debug_overlay_formatter.gd](/home/chj/projects/ashfork/src/debug/debug_overlay_formatter.gd): debug window text formatting
- [src/interaction/object_interaction_controller.gd](/home/chj/projects/ashfork/src/interaction/object_interaction_controller.gd): object picking, selected-object state, and pick-contention warnings
- [src/pathing/hex_pathfinder.gd](/home/chj/projects/ashfork/src/pathing/hex_pathfinder.gd): cell-based A* pathfinding over the offset hex grid
- [src/objects/game_object_archetype_catalog.gd](/home/chj/projects/ashfork/src/objects/game_object_archetype_catalog.gd): reusable object definitions used by brushes and map loading
- [src/objects/object_visual_library.gd](/home/chj/projects/ashfork/src/objects/object_visual_library.gd): generated visual specs for object rendering, preview bounds, and interaction bounds
- [src/objects/game_world_state.gd](/home/chj/projects/ashfork/src/objects/game_world_state.gd): object occupancy, brush selection, paint/move logic
- [src/map/map_codec.gd](/home/chj/projects/ashfork/src/map/map_codec.gd): JSON map encoding, decoding, and validation
- [src/map/map_file_store.gd](/home/chj/projects/ashfork/src/map/map_file_store.gd): bundled default-map loading and `user://maps` save/load
- [src/map/hex_grid_math.gd](/home/chj/projects/ashfork/src/map/hex_grid_math.gd): hex layout, bounds, and picking math
- [src/map/map_menu.gd](/home/chj/projects/ashfork/src/map/map_menu.gd): `Ctrl + M` map menu UI
- [tests/test_runner.gd](/home/chj/projects/ashfork/tests/test_runner.gd): headless smoke tests and math/state assertions

## Source folders

- `src/camera`: camera rig and camera state
- `src/debug`: debug launcher, windows, and text formatting
- `src/interaction`: hex focus overlay, object picking, and object action menu
- `src/map`: grid math/view plus map save/load UI and codecs
- `src/modes`: first-class mode cycling
- `src/objects`: world object records, catalog, state, and rendering
- `src/pathing`: hex-grid pathfinding
- `src/paint`: brush palette, paint preview, and paint-specific mesh helpers
- `src/ui`: shared window chrome

## Tests

Run:

```bash
./scripts/run-tests.sh
```

## Notes for agents

- Keep new gameplay state in small RefCounted helpers where possible.
- Hex focus is drawn by `HexInteractionOverlay`, separate from the base grid, so later movement/path overlays have a home.
- The PC is a singleton brush target. NPCs are instance-based.
- Map files store object instances by `archetype_id`, hex coordinates, and paint rotation; archetype data stays in code for now.
- PC/NPC are movable; walls and obstacles block movement. PC/NPC do not block pathfinding yet.
- Generated box visuals are only the first object-library render kind; the library is expected to grow.
- Object interaction currently uses `Area3D + CollisionShape3D + BoxShape3D` as invisible physics picking bounds. Revisit this after more Godot physics-picking experience.
- If multiple object picks are effectively tied, the picker logs a Godot console warning and selects the nearest deterministic object.
- Debug text windows should keep `mouse_filter = IGNORE`; clickable debug launcher buttons should receive input.
