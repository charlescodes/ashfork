# Ashfork

Ashfork is a Fallout 2 spiritual successor built in Godot 4.4. This README stays short for agents.

## Current state

- 3D prototype with a centered pointy-top hex grid on the x-z floor plane
- Grid is `100 x 150`, with `1 ft` hex sides and `1 in` black strokes
- Hovering a tile highlights it and shows the hex plus occupant list
- Startup loads [maps/default.ashmap.json](/home/chj/projects/ashfork/maps/default.ashmap.json), currently a one-PC map
- PC, NPC, long wall, and short wall archetypes are paintable hex occupants with a simple brush palette
- `'` cycles game modes; hover mode is the default and paint mode is next
- `Ctrl + LMB` paints the selected brush onto the hovered hex while in paint mode
- `,` and `.` cycle the brush palette while in paint mode
- `U` and `O` rotate the active paint placement through six hex-relative orientations
- `Ctrl + M` opens the map menu for New, Save, and Load
- Runtime map saves are JSON files under Godot's `user://maps` folder
- Preview object stays locked to the hovered hex and shows its placement orientation with an arrow
- `;` toggles the debug launcher in the bottom-left
- Debug launcher buttons toggle separate `CAM`, `MODE`, `WRLD`, and `CTRL` windows
- Camera starts at `15 ft`, pans with right-drag, and uses `Shift` for half-speed pan
- `+` / `-` adjust angle, `[` / `]` adjust height, `ESC` quits

## Important scripts

- [src/app/main.gd](/home/chj/projects/ashfork/src/app/main.gd): scene orchestration, input, hover, painting, overlay wiring
- [src/modes/game_mode_controller.gd](/home/chj/projects/ashfork/src/modes/game_mode_controller.gd): ordered hover/paint mode cycling
- [src/debug/debug_overlay.gd](/home/chj/projects/ashfork/src/debug/debug_overlay.gd): semicolon debug launcher and togglable windows
- [src/debug/debug_overlay_formatter.gd](/home/chj/projects/ashfork/src/debug/debug_overlay_formatter.gd): debug window text formatting
- [src/objects/game_object_archetype_catalog.gd](/home/chj/projects/ashfork/src/objects/game_object_archetype_catalog.gd): reusable object definitions used by brushes and map loading
- [src/objects/game_world_state.gd](/home/chj/projects/ashfork/src/objects/game_world_state.gd): object occupancy, brush selection, paint/move logic
- [src/map/map_codec.gd](/home/chj/projects/ashfork/src/map/map_codec.gd): JSON map encoding, decoding, and validation
- [src/map/map_file_store.gd](/home/chj/projects/ashfork/src/map/map_file_store.gd): bundled default-map loading and `user://maps` save/load
- [src/map/hex_grid_math.gd](/home/chj/projects/ashfork/src/map/hex_grid_math.gd): hex layout, bounds, and picking math
- [src/map/map_menu.gd](/home/chj/projects/ashfork/src/map/map_menu.gd): `Ctrl + M` map menu UI
- [tests/test_runner.gd](/home/chj/projects/ashfork/tests/test_runner.gd): headless smoke tests and math/state assertions

## Source folders

- `src/camera`: camera rig and camera state
- `src/debug`: debug launcher, windows, and text formatting
- `src/map`: grid math/view plus map save/load UI and codecs
- `src/modes`: first-class mode cycling
- `src/objects`: world object records, catalog, state, and rendering
- `src/paint`: brush palette, paint preview, and paint-specific mesh helpers
- `src/ui`: shared window chrome

## Tests

Run:

```bash
./scripts/run-tests.sh
```

## Notes for agents

- Keep new gameplay state in small RefCounted helpers where possible.
- Hex hover should stay tile-based; object lists are derived from the hovered cell.
- The PC is a singleton brush target. NPCs are instance-based.
- Map files store object instances by `archetype_id`, hex coordinates, and paint rotation; archetype data stays in code for now.
- Debug text windows should keep `mouse_filter = IGNORE`; clickable debug launcher buttons should receive input.
