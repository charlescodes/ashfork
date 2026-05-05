# AI Source Map For `src`

> Generated from source by `scripts/generate-src-map.py`. Do not edit by hand.

## Summary

- Scripts: 30
- Classes: 29
- Folders: 11
- Dependency edges: 48

## Folder Map

| Folder | Role | Scripts |
| --- | --- | --- |
| `src` | source root |  |
| `src/app` | application composition, input routing, and runtime orchestration | `main.gd` |
| `src/camera` | camera state and camera rig behavior | `camera_rig.gd`, `camera_state.gd` |
| `src/debug` | debug overlay UI and formatting | `debug_overlay.gd`, `debug_overlay_formatter.gd` |
| `src/interaction` | cursor focus, object picking, and action prompts/menus | `hex_interaction_overlay.gd`, `interaction_constants.gd`, `interaction_prompt_overlay.gd`, `object_action_menu.gd`, `object_interaction_controller.gd` |
| `src/map` | hex grid math, rendering, map codec, and map file UI | `hex_grid_math.gd`, `hex_grid_view.gd`, `map_codec.gd`, `map_file_store.gd`, `map_menu.gd` |
| `src/modes` | game mode state and mode cycling | `game_mode_controller.gd` |
| `src/objects` | world object state, archetypes, visuals, movement, and views | `game_object_archetype_catalog.gd`, `game_object_record.gd`, `game_world_state.gd`, `object_movement_controller.gd`, `object_util.gd`, `object_visual_library.gd`, `painted_object_view.gd`, `world_object_layer.gd` |
| `src/paint` | paint brushes, placement preview, and paint mesh helpers | `outline_mesh_builder.gd`, `paint_brush.gd`, `paint_brush_palette.gd`, `paint_preview_view.gd` |
| `src/pathing` | hex-grid pathfinding | `hex_pathfinder.gd` |
| `src/ui` | shared UI widgets | `ui_window.gd` |

## Class And Base Index

| Class | Extends | Role | Script |
| --- | --- | --- | --- |
| `CameraRig` | `Node3D` | 3D scene node | `src/camera/camera_rig.gd` |
| `CameraState` | `RefCounted` | state/service/helper | `src/camera/camera_state.gd` |
| `DebugOverlay` | `CanvasLayer` | UI overlay layer | `src/debug/debug_overlay.gd` |
| `DebugOverlayFormatter` | `RefCounted` | state/service/helper | `src/debug/debug_overlay_formatter.gd` |
| `GameModeController` | `RefCounted` | state/service/helper | `src/modes/game_mode_controller.gd` |
| `GameObjectArchetypeCatalog` | `RefCounted` | state/service/helper | `src/objects/game_object_archetype_catalog.gd` |
| `GameObjectRecord` | `RefCounted` | state/service/helper | `src/objects/game_object_record.gd` |
| `GameWorldState` | `RefCounted` | state/service/helper | `src/objects/game_world_state.gd` |
| `HexGridMath` | `RefCounted` | state/service/helper | `src/map/hex_grid_math.gd` |
| `HexGridView` | `Node3D` | 3D scene node | `src/map/hex_grid_view.gd` |
| `HexInteractionOverlay` | `Node3D` | 3D scene node | `src/interaction/hex_interaction_overlay.gd` |
| `HexPathfinder` | `RefCounted` | state/service/helper | `src/pathing/hex_pathfinder.gd` |
| `InteractionConstants` | `RefCounted` | state/service/helper | `src/interaction/interaction_constants.gd` |
| `InteractionPromptOverlay` | `CanvasLayer` | UI overlay layer | `src/interaction/interaction_prompt_overlay.gd` |
| `MapCodec` | `RefCounted` | state/service/helper | `src/map/map_codec.gd` |
| `MapFileStore` | `RefCounted` | state/service/helper | `src/map/map_file_store.gd` |
| `MapMenu` | `CanvasLayer` | UI overlay layer | `src/map/map_menu.gd` |
| `ObjectActionMenu` | `CanvasLayer` | UI overlay layer | `src/interaction/object_action_menu.gd` |
| `ObjectInteractionController` | `RefCounted` | state/service/helper | `src/interaction/object_interaction_controller.gd` |
| `ObjectMovementController` | `RefCounted` | state/service/helper | `src/objects/object_movement_controller.gd` |
| `ObjectUtil` | `RefCounted` | state/service/helper | `src/objects/object_util.gd` |
| `ObjectVisualLibrary` | `RefCounted` | state/service/helper | `src/objects/object_visual_library.gd` |
| `OutlineMeshBuilder` | `RefCounted` | state/service/helper | `src/paint/outline_mesh_builder.gd` |
| `PaintBrush` | `RefCounted` | state/service/helper | `src/paint/paint_brush.gd` |
| `PaintBrushPalette` | `RefCounted` | state/service/helper | `src/paint/paint_brush_palette.gd` |
| `PaintPreviewView` | `Node3D` | 3D scene node | `src/paint/paint_preview_view.gd` |
| `PaintedObjectView` | `Node3D` | 3D scene node | `src/objects/painted_object_view.gd` |
| `UIWindow` | `PanelContainer` | UI control | `src/ui/ui_window.gd` |
| `WorldObjectLayer` | `Node3D` | 3D scene node | `src/objects/world_object_layer.gd` |

## Dependency Overview

Most referenced source scripts:
- `src/objects/object_util.gd` referenced by 9 script(s)
- `src/map/hex_grid_math.gd` referenced by 6 script(s)
- `src/objects/object_visual_library.gd` referenced by 3 script(s)
- `src/ui/ui_window.gd` referenced by 3 script(s)
- `src/camera/camera_state.gd` referenced by 2 script(s)
- `src/interaction/interaction_constants.gd` referenced by 2 script(s)
- `src/camera/camera_rig.gd` referenced by 1 script(s)
- `src/debug/debug_overlay.gd` referenced by 1 script(s)
- `src/debug/debug_overlay_formatter.gd` referenced by 1 script(s)
- `src/interaction/hex_interaction_overlay.gd` referenced by 1 script(s)

Per-script source dependencies:
- `src/app/main.gd`: `CameraRigScript` -> `src/camera/camera_rig.gd`, `CameraStateScript` -> `src/camera/camera_state.gd`, `DebugOverlayFormatterScript` -> `src/debug/debug_overlay_formatter.gd`, `DebugOverlayScript` -> `src/debug/debug_overlay.gd`, `GameModeControllerScript` -> `src/modes/game_mode_controller.gd`, `GameWorldStateScript` -> `src/objects/game_world_state.gd`, `HexInteractionOverlayScript` -> `src/interaction/hex_interaction_overlay.gd`, `HexGridMath` -> `src/map/hex_grid_math.gd`, `HexGridViewScript` -> `src/map/hex_grid_view.gd`, `HexPathfinderScript` -> `src/pathing/hex_pathfinder.gd`, `InteractionPromptOverlayScript` -> `src/interaction/interaction_prompt_overlay.gd`, `MapFileStoreScript` -> `src/map/map_file_store.gd`, `MapMenuScript` -> `src/map/map_menu.gd`, `ObjectActionMenuScript` -> `src/interaction/object_action_menu.gd`, `ObjectInteractionControllerScript` -> `src/interaction/object_interaction_controller.gd`, `ObjectMovementControllerScript` -> `src/objects/object_movement_controller.gd`, `ObjectUtilScript` -> `src/objects/object_util.gd`, `PaintPreviewViewScript` -> `src/paint/paint_preview_view.gd`, `WorldObjectLayerScript` -> `src/objects/world_object_layer.gd`
- `src/camera/camera_rig.gd`: `CameraStateScript` -> `src/camera/camera_state.gd`
- `src/debug/debug_overlay.gd`: `UIWindowScript` -> `src/ui/ui_window.gd`
- `src/debug/debug_overlay_formatter.gd`: `ObjectUtilScript` -> `src/objects/object_util.gd`
- `src/interaction/hex_interaction_overlay.gd`: `HexGridMathScript` -> `src/map/hex_grid_math.gd`
- `src/interaction/object_action_menu.gd`: `ObjectUtilScript` -> `src/objects/object_util.gd`, `UIWindowScript` -> `src/ui/ui_window.gd`
- `src/interaction/object_interaction_controller.gd`: `InteractionConstantsScript` -> `src/interaction/interaction_constants.gd`, `ObjectUtilScript` -> `src/objects/object_util.gd`
- `src/map/map_codec.gd`: `HexGridMathScript` -> `src/map/hex_grid_math.gd`, `ObjectUtilScript` -> `src/objects/object_util.gd`
- `src/map/map_file_store.gd`: `MapCodecScript` -> `src/map/map_codec.gd`
- `src/map/map_menu.gd`: `UIWindowScript` -> `src/ui/ui_window.gd`
- `src/objects/game_object_archetype_catalog.gd`: `GameObjectRecordScript` -> `src/objects/game_object_record.gd`, `ObjectVisualLibraryScript` -> `src/objects/object_visual_library.gd`, `PaintBrushPaletteScript` -> `src/paint/paint_brush_palette.gd`, `PaintBrushScript` -> `src/paint/paint_brush.gd`
- `src/objects/game_world_state.gd`: `GameObjectArchetypeCatalogScript` -> `src/objects/game_object_archetype_catalog.gd`, `ObjectUtilScript` -> `src/objects/object_util.gd`
- `src/objects/object_movement_controller.gd`: `HexGridMathScript` -> `src/map/hex_grid_math.gd`
- `src/objects/painted_object_view.gd`: `InteractionConstantsScript` -> `src/interaction/interaction_constants.gd`, `ObjectUtilScript` -> `src/objects/object_util.gd`, `ObjectVisualLibraryScript` -> `src/objects/object_visual_library.gd`
- `src/objects/world_object_layer.gd`: `PaintedObjectViewScript` -> `src/objects/painted_object_view.gd`, `HexGridMathScript` -> `src/map/hex_grid_math.gd`, `ObjectUtilScript` -> `src/objects/object_util.gd`
- `src/paint/paint_preview_view.gd`: `OutlineMeshBuilderScript` -> `src/paint/outline_mesh_builder.gd`, `ObjectUtilScript` -> `src/objects/object_util.gd`, `ObjectVisualLibraryScript` -> `src/objects/object_visual_library.gd`
- `src/pathing/hex_pathfinder.gd`: `HexGridMathScript` -> `src/map/hex_grid_math.gd`

## Subsystem Notes

- `src/app`: application composition, input routing, and runtime orchestration.
- `src/camera`: camera state and camera rig behavior.
- `src/debug`: debug overlay UI and formatting.
- `src/interaction`: cursor focus, object picking, and action prompts/menus.
- `src/map`: hex grid math, rendering, map codec, and map file UI.
- `src/modes`: game mode state and mode cycling.
- `src/objects`: world object state, archetypes, visuals, movement, and views.
- `src/paint`: paint brushes, placement preview, and paint mesh helpers.
- `src/pathing`: hex-grid pathfinding.
- `src/ui`: shared UI widgets.

## Per-Script Inventory

### `src/app/main.gd`

- Identity: `main`
- Extends: `Node3D`
- Role: application scene root
- Lines: 772
- Dependencies:
  - line 3: `CameraRigScript` preload -> `src/camera/camera_rig.gd`
  - line 4: `CameraStateScript` preload -> `src/camera/camera_state.gd`
  - line 5: `DebugOverlayFormatterScript` preload -> `src/debug/debug_overlay_formatter.gd`
  - line 6: `DebugOverlayScript` preload -> `src/debug/debug_overlay.gd`
  - line 7: `GameModeControllerScript` preload -> `src/modes/game_mode_controller.gd`
  - line 8: `GameWorldStateScript` preload -> `src/objects/game_world_state.gd`
  - line 9: `HexInteractionOverlayScript` preload -> `src/interaction/hex_interaction_overlay.gd`
  - line 10: `HexGridMath` preload -> `src/map/hex_grid_math.gd`
  - line 11: `HexGridViewScript` preload -> `src/map/hex_grid_view.gd`
  - line 12: `HexPathfinderScript` preload -> `src/pathing/hex_pathfinder.gd`
  - line 13: `InteractionPromptOverlayScript` preload -> `src/interaction/interaction_prompt_overlay.gd`
  - line 14: `MapFileStoreScript` preload -> `src/map/map_file_store.gd`
  - line 15: `MapMenuScript` preload -> `src/map/map_menu.gd`
  - line 16: `ObjectActionMenuScript` preload -> `src/interaction/object_action_menu.gd`
  - line 17: `ObjectInteractionControllerScript` preload -> `src/interaction/object_interaction_controller.gd`
  - line 18: `ObjectMovementControllerScript` preload -> `src/objects/object_movement_controller.gd`
  - line 19: `ObjectUtilScript` preload -> `src/objects/object_util.gd`
  - line 20: `PaintPreviewViewScript` preload -> `src/paint/paint_preview_view.gd`
  - line 21: `WorldObjectLayerScript` preload -> `src/objects/world_object_layer.gd`
- Instantiations:
  - line 53: `GameModeControllerScript.new()` -> `GameModeController`
  - line 54: `GameWorldStateScript.new()` -> `GameWorldState`
  - line 128: `WorldEnvironment.new()` -> `unresolved/builtin`
  - line 129: `Environment.new()` -> `unresolved/builtin`
  - line 138: `DirectionalLight3D.new()` -> `unresolved/builtin`
  - line 145: `HexGridViewScript.new()` -> `HexGridView`
  - line 155: `HexInteractionOverlayScript.new()` -> `HexInteractionOverlay`
  - line 166: `CameraRigScript.new()` -> `CameraRig`
  - line 172: `ObjectInteractionControllerScript.new()` -> `ObjectInteractionController`
  - line 176: `ObjectMovementControllerScript.new()` -> `ObjectMovementController`
  - line 186: `WorldObjectLayerScript.new()` -> `WorldObjectLayer`
  - line 197: `PaintPreviewViewScript.new()` -> `PaintPreviewView`
  - line 203: `DebugOverlayScript.new()` -> `DebugOverlay`
  - line 208: `MapMenuScript.new()` -> `MapMenu`
  - line 217: `InteractionPromptOverlayScript.new()` -> `InteractionPromptOverlay`
  - line 413: `ObjectActionMenuScript.new()` -> `ObjectActionMenu`
- Constants:
  - line 3: `CameraRigScript = preload("res://src/camera/camera_rig.gd")`
  - line 4: `CameraStateScript = preload("res://src/camera/camera_state.gd")`
  - line 5: `DebugOverlayFormatterScript = preload("res://src/debug/debug_overlay_formatter.gd")`
  - line 6: `DebugOverlayScript = preload("res://src/debug/debug_overlay.gd")`
  - line 7: `GameModeControllerScript = preload("res://src/modes/game_mode_controller.gd")`
  - line 8: `GameWorldStateScript = preload("res://src/objects/game_world_state.gd")`
  - line 9: `HexInteractionOverlayScript = preload("res://src/interaction/hex_interaction_overlay.gd")`
  - line 10: `HexGridMath = preload("res://src/map/hex_grid_math.gd")`
  - line 11: `HexGridViewScript = preload("res://src/map/hex_grid_view.gd")`
  - line 12: `HexPathfinderScript = preload("res://src/pathing/hex_pathfinder.gd")`
  - line 13: `InteractionPromptOverlayScript = preload("res://src/interaction/interaction_prompt_overlay.gd")`
  - line 14: `MapFileStoreScript = preload("res://src/map/map_file_store.gd")`
  - line 15: `MapMenuScript = preload("res://src/map/map_menu.gd")`
  - line 16: `ObjectActionMenuScript = preload("res://src/interaction/object_action_menu.gd")`
  - line 17: `ObjectInteractionControllerScript = preload("res://src/interaction/object_interaction_controller.gd")`
  - line 18: `ObjectMovementControllerScript = preload("res://src/objects/object_movement_controller.gd")`
  - line 19: `ObjectUtilScript = preload("res://src/objects/object_util.gd")`
  - line 20: `PaintPreviewViewScript = preload("res://src/paint/paint_preview_view.gd")`
  - line 21: `WorldObjectLayerScript = preload("res://src/objects/world_object_layer.gd")`
  - line 23: `ANGLE_STEP_DEGREES = 1.0`
  - line 24: `HEIGHT_STEP_FEET = 1.0`
  - line 25: `PREVIEW_PAN_SCALE = 0.5`
  - line 26: `PREVIEW_PAN_SCALE_SLOW = 0.25`
- Members:
  - line 28: `_camera_rig` (private)
  - line 29: `_debug_overlay` (private)
  - line 30: `_game_world` (private)
  - line 31: `_hex_grid` (private)
  - line 32: `_hex_overlay` (private)
  - line 33: `_interaction_controller` (private)
  - line 34: `_map_menu` (private)
  - line 35: `_mode_controller` (private)
  - line 36: `_movement_controller` (private)
  - line 37: `_object_action_menu` (private)
  - line 38: `_object_layer` (private)
  - line 39: `_preview_view` (private)
  - line 40: `_prompt_overlay` (private)
  - line 41: `_world_environment: WorldEnvironment` (private)
  - line 42: `_dir_light: DirectionalLight3D` (private)
  - line 43: `_focused_cell: Dictionary = {}` (private)
  - line 44: `_move_target_object_id = ""` (private)
  - line 45: `_move_source_cell: Dictionary = {}` (private)
  - line 46: `_move_preview_path: Array = []` (private)
  - line 47: `_last_move_preview_cell: Dictionary = {}` (private)
  - line 48: `_current_map_name = ""` (private)
  - line 49: `_dragging_right = false` (private)
- Methods:
  - lines 52-71: `func _ready() -> void:` (instance, private)
  - lines 72-84: `func _process(delta: float) -> void:` (instance, private)
  - lines 85-126: `func _unhandled_input(event: InputEvent) -> void:` (instance, private)
  - lines 127-143: `func _create_world() -> void:` (instance, private)
  - lines 144-153: `func _create_hex_grid() -> void:` (instance, private)
  - lines 154-164: `func _create_hex_overlay() -> void:` (instance, private)
  - lines 165-170: `func _create_camera() -> void:` (instance, private)
  - lines 171-174: `func _create_interaction_controller() -> void:` (instance, private)
  - lines 175-184: `func _create_movement_controller() -> void:` (instance, private)
  - lines 185-195: `func _create_object_layer() -> void:` (instance, private)
  - lines 196-201: `func _create_preview() -> void:` (instance, private)
  - lines 202-206: `func _create_overlay() -> void:` (instance, private)
  - lines 207-215: `func _create_map_menu() -> void:` (instance, private)
  - lines 216-221: `func _create_prompt_overlay() -> void:` (instance, private)
  - lines 222-249: `func _handle_key(event: InputEventKey) -> void:` (instance, private)
  - lines 250-257: `func _handle_map_menu_key(event: InputEventKey) -> bool:` (instance, private)
  - lines 258-273: `func _handle_escape() -> void:` (instance, private)
  - lines 274-281: `func _commit_paint() -> void:` (instance, private)
  - lines 282-291: `func _sync_world_objects() -> void:` (instance, private)
  - lines 292-306: `func _load_default_map() -> Dictionary:` (instance, private)
  - lines 307-323: `func _on_map_menu_save_requested(map_name: String) -> void:` (instance, private)
  - lines 324-344: `func _on_map_menu_load_requested(map_name: String) -> void:` (instance, private)
  - lines 345-359: `func _on_map_menu_new_requested() -> void:` (instance, private)
  - lines 360-367: `func _toggle_map_menu() -> void:` (instance, private)
  - lines 368-379: `func _open_map_menu() -> void:` (instance, private)
  - lines 380-386: `func _close_map_menu() -> void:` (instance, private)
  - lines 387-390: `func _is_map_menu_visible() -> bool:` (instance, private)
  - lines 391-410: `func _handle_interact_click(cursor_position: Vector2) -> void:` (instance, private)
  - lines 411-420: `func _open_object_action_menu(object, cursor_position: Vector2) -> void:` (instance, private)
  - lines 421-429: `func _close_object_action_menu(clear_selection: bool = true) -> void:` (instance, private)
  - lines 430-438: `func _on_object_menu_rotate_requested(object_id: String) -> void:` (instance, private)
  - lines 439-448: `func _on_object_menu_move_requested(object_id: String) -> void:` (instance, private)
  - lines 449-455: `func _on_object_action_menu_tree_exited(menu) -> void:` (instance, private)
  - lines 456-459: `func _is_object_action_menu_visible() -> bool:` (instance, private)
  - lines 460-478: `func _begin_move_targeting(object_id: String) -> void:` (instance, private)
  - lines 479-490: `func _cancel_move_targeting(clear_path: bool = true) -> void:` (instance, private)
  - lines 491-497: `func _cancel_active_movement() -> void:` (instance, private)
  - lines 498-544: `func _update_move_target_preview(force: bool = false) -> void:` (instance, private)
  - lines 545-561: `func _handle_move_destination_click() -> void:` (instance, private)
  - lines 562-582: `func _start_object_movement(path: Array) -> void:` (instance, private)
  - lines 583-601: `func _update_active_movement(delta: float) -> void:` (instance, private)
  - lines 602-605: `func _is_move_targeting() -> bool:` (instance, private)
  - lines 606-641: `func _update_focused_cell() -> void:` (instance, private)
  - lines 642-651: `func _clear_focused_cell() -> void:` (instance, private)
  - lines 652-662: `func _sync_focused_cell_overlay() -> void:` (instance, private)
  - lines 663-683: `func _update_preview() -> void:` (instance, private)
  - lines 684-743: `func _update_overlay() -> void:` (instance, private)
  - lines 744-755: `func _cycle_mode() -> void:` (instance, private)
  - lines 756-759: `func _is_hex_inspector_mode() -> bool:` (instance, private)
  - lines 760-763: `func _is_interact_mode() -> bool:` (instance, private)
  - lines 764-767: `func _is_paint_mode() -> bool:` (instance, private)
  - lines 768-772: `func _cells_equal(a: Dictionary, b: Dictionary) -> bool:` (instance, private)

### `src/camera/camera_rig.gd`

- Identity: `CameraRig`
- Extends: `Node3D`
- Role: 3D scene node
- Lines: 91
- Dependencies:
  - line 4: `CameraStateScript` preload -> `src/camera/camera_state.gd`
- Instantiations:
  - line 8: `CameraStateScript.new()` -> `CameraState`
  - line 89: `Camera3D.new()` -> `unresolved/builtin`
- Constants:
  - line 4: `CameraStateScript = preload("res://src/camera/camera_state.gd")`
- Members:
  - line 6: `@export pan_speed = 0.06` (public)
  - line 8: `state: CameraState = CameraStateScript.new()` (public)
  - line 10: `_camera: Camera3D` (private)
- Methods:
  - lines 13-16: `func _init() -> void:` (instance, private)
  - lines 17-23: `func _ready() -> void:` (instance, private)
  - lines 24-28: `func get_camera() -> Camera3D:` (instance, public)
  - lines 29-33: `func get_snapshot() -> Dictionary:` (instance, public)
  - lines 34-39: `func nudge_height(delta_feet: float) -> void:` (instance, public)
  - lines 40-45: `func nudge_pitch(delta_degrees: float) -> void:` (instance, public)
  - lines 46-51: `func nudge_yaw(delta_degrees: float) -> void:` (instance, public)
  - lines 52-67: `func pan(mouse_delta: Vector2, speed_multiplier: float = 1.0) -> void:` (instance, public)
  - lines 68-81: `func _sync_camera() -> void:` (instance, private)
  - lines 82-91: `func _ensure_camera() -> void:` (instance, private)

### `src/camera/camera_state.gd`

- Identity: `CameraState`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 40
- Constants:
  - line 4: `DEFAULT_HEIGHT_FEET = 15.0`
  - line 5: `DEFAULT_PITCH_DEGREES = 45.0`
  - line 6: `DEFAULT_YAW_DEGREES = 45.0`
  - line 7: `MIN_HEIGHT_FEET = 1.0`
  - line 8: `MIN_PITCH_DEGREES = 15.0`
  - line 9: `MAX_PITCH_DEGREES = 80.0`
- Members:
  - line 11: `position = Vector3.ZERO` (public)
  - line 12: `height_feet = DEFAULT_HEIGHT_FEET` (public)
  - line 13: `pitch_degrees = DEFAULT_PITCH_DEGREES` (public)
  - line 14: `yaw_degrees = DEFAULT_YAW_DEGREES` (public)
- Methods:
  - lines 17-20: `func nudge_height(delta_feet: float) -> void:` (instance, public)
  - lines 21-24: `func nudge_pitch(delta_degrees: float) -> void:` (instance, public)
  - lines 25-28: `func nudge_yaw(delta_degrees: float) -> void:` (instance, public)
  - lines 29-32: `func pan(world_delta: Vector3) -> void:` (instance, public)
  - lines 33-40: `func snapshot(camera_position: Vector3) -> Dictionary:` (instance, public)

### `src/debug/debug_overlay.gd`

- Identity: `DebugOverlay`
- Extends: `CanvasLayer`
- Role: UI overlay layer
- Lines: 236
- Dependencies:
  - line 4: `UIWindowScript` preload -> `src/ui/ui_window.gd`
- Instantiations:
  - line 100: `Control.new()` -> `unresolved/builtin`
  - line 111: `PanelContainer.new()` -> `unresolved/builtin`
  - line 124: `MarginContainer.new()` -> `unresolved/builtin`
  - line 132: `HBoxContainer.new()` -> `unresolved/builtin`
  - line 137: `Button.new()` -> `unresolved/builtin`
  - line 150: `UIWindowScript.new()` -> `UIWindow`
  - line 166: `Label.new()` -> `unresolved/builtin`
- Constants:
  - line 4: `UIWindowScript = preload("res://src/ui/ui_window.gd")`
  - line 6: `WINDOW_CAMERA = "camera"`
  - line 7: `WINDOW_MODE = "mode"`
  - line 8: `WINDOW_WORLD = "world"`
  - line 9: `WINDOW_CONTROLS = "controls"`
- Members:
  - line 11: `_root: Control` (private)
  - line 12: `_launcher: PanelContainer` (private)
  - line 13: `_buttons: Dictionary = {}` (private)
  - line 14: `_windows: Dictionary = {}` (private)
  - line 15: `_labels: Dictionary = {}` (private)
  - line 16: `_window_order = [` (private)
- Methods:
  - lines 24-27: `func _init() -> void:` (instance, private)
  - lines 28-31: `func _ready() -> void:` (instance, private)
  - lines 32-36: `func set_camera_text(text: String) -> void:` (instance, public)
  - lines 37-41: `func set_mode_text(text: String) -> void:` (instance, public)
  - lines 42-46: `func set_world_text(text: String) -> void:` (instance, public)
  - lines 47-51: `func set_controls_text(text: String) -> void:` (instance, public)
  - lines 52-55: `func set_footer_text(text: String) -> void:` (instance, public)
  - lines 56-60: `func set_overlay_visible(visible: bool) -> void:` (instance, public)
  - lines 61-65: `func is_overlay_visible() -> bool:` (instance, public)
  - lines 66-75: `func set_window_visible(window_id: String, visible: bool) -> void:` (instance, public)
  - lines 76-79: `func toggle_window(window_id: String) -> void:` (instance, public)
  - lines 80-87: `func is_window_visible(window_id: String) -> bool:` (instance, public)
  - lines 88-95: `func get_window_text(window_id: String) -> String:` (instance, public)
  - lines 96-109: `func _ensure_ui() -> void:` (instance, private)
  - lines 110-146: `func _create_launcher() -> void:` (instance, private)
  - lines 147-164: `func _create_windows() -> void:` (instance, private)
  - lines 165-174: `func _build_label() -> Label:` (instance, private)
  - lines 175-181: `func _set_window_text(window_id: String, text: String) -> void:` (instance, private)
  - lines 182-188: `func _on_launcher_button_pressed(window_id: String) -> void:` (instance, private)
  - lines 189-202: `func _button_label(window_id: String) -> String:` (instance, private)
  - lines 203-216: `func _window_title(window_id: String) -> String:` (instance, private)
  - lines 217-230: `func _window_slot(window_id: String) -> Rect2:` (instance, private)
  - lines 231-236: `func _set_mouse_filter_recursive(node: Node, mouse_filter: int) -> void:` (instance, private)

### `src/debug/debug_overlay_formatter.gd`

- Identity: `DebugOverlayFormatter`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 147
- Dependencies:
  - line 4: `ObjectUtilScript` preload -> `src/objects/object_util.gd`
- Constants:
  - line 4: `ObjectUtilScript = preload("res://src/objects/object_util.gd")`
- Methods:
  - lines 7-23: `static func format_camera_panel( camera_position: Vector3, rig_position: Vector3, height_feet: float, pitch_degrees: float, yaw_degrees: float ) -> String:` (static, public)
  - lines 24-57: `static func format_mode_panel( mode_id: String, mode_label: String, mode_index: int, mode_count: int, cell: Dictionary, occupants: Array, brush, brush_index: int, brush_count: int, paint_rotation_step: int = 0, paint_yaw_degrees: float = 0.0, interaction_snapshot: Dictionary = {} ) -> String:` (static, public)
  - lines 58-70: `static func format_world_panel( map_name: String, object_count: int, object_counts: Dictionary ) -> String:` (static, public)
  - lines 71-79: `static func format_controls_panel() -> String:` (static, public)
  - lines 80-96: `static func _format_inspector_details(cell: Dictionary, occupants: Array) -> String:` (static, private)
  - lines 97-118: `static func _format_paint_details( brush, brush_index: int, brush_count: int, paint_rotation_step: int, paint_yaw_degrees: float ) -> String:` (static, private)
  - lines 119-129: `static func _format_interact_details(interaction_snapshot: Dictionary) -> String:` (static, private)
  - lines 130-142: `static func _format_counts(object_counts: Dictionary) -> String:` (static, private)
  - lines 143-147: `static func _format_occupant(occupant) -> String:` (static, private)

### `src/interaction/hex_interaction_overlay.gd`

- Identity: `HexInteractionOverlay`
- Extends: `Node3D`
- Role: 3D scene node
- Lines: 183
- Dependencies:
  - line 4: `HexGridMathScript` preload -> `src/map/hex_grid_math.gd`
- Instantiations:
  - line 86: `MeshInstance3D.new()` -> `unresolved/builtin`
  - line 92: `MeshInstance3D.new()` -> `unresolved/builtin`
  - line 99: `SurfaceTool.new()` -> `unresolved/builtin`
  - line 116: `SurfaceTool.new()` -> `unresolved/builtin`
  - line 149: `StandardMaterial3D.new()` -> `unresolved/builtin`
- Constants:
  - line 4: `HexGridMathScript = preload("res://src/map/hex_grid_math.gd")`
- Members:
  - line 6: `@export focus_stroke_width = HexGridMath.DEFAULT_FOCUS_STROKE_WIDTH` (public)
  - line 7: `@export path_stroke_width = HexGridMath.DEFAULT_STROKE_WIDTH` (public)
  - line 9: `rows = HexGridMath.DEFAULT_ROWS` (public)
  - line 10: `columns = HexGridMath.DEFAULT_COLUMNS` (public)
  - line 11: `side_length = HexGridMath.DEFAULT_SIDE_LENGTH` (public)
  - line 12: `grid_center = Vector3.ZERO` (public)
  - line 14: `_focus_mesh: MeshInstance3D` (private)
  - line 15: `_path_mesh: MeshInstance3D` (private)
  - line 16: `_focused_cell = {"row": -1, "column": -1}` (private)
  - line 17: `_path_cells: Array = []` (private)
- Methods:
  - lines 20-23: `func _ready() -> void:` (instance, private)
  - lines 24-31: `func configure_grid(rows_value: int, columns_value: int, side_length_value: float, grid_center_value: Vector3) -> void:` (instance, public)
  - lines 32-47: `func set_focused_cell(cell: Dictionary) -> void:` (instance, public)
  - lines 48-56: `func clear_focused_cell() -> void:` (instance, public)
  - lines 57-66: `func set_path_cells(cells: Array) -> void:` (instance, public)
  - lines 67-72: `func clear_path() -> void:` (instance, public)
  - lines 73-79: `func get_focused_cell() -> Dictionary:` (instance, public)
  - lines 80-83: `func get_path_cells() -> Array:` (instance, public)
  - lines 84-97: `func _ensure_nodes() -> void:` (instance, private)
  - lines 98-114: `func _build_mesh_for_cell(cell: Dictionary, thickness: float, color: Color, offset: Vector3) -> Mesh:` (instance, private)
  - lines 115-144: `func _build_path_mesh(cells: Array, thickness: float, color: Color, offset: Vector3) -> Mesh:` (instance, private)
  - lines 145-158: `func _apply_mesh_material(mesh: Mesh, color: Color) -> void:` (instance, private)
  - lines 159-177: `func _add_edge_quad(surface_tool: SurfaceTool, start: Vector3, end: Vector3, thickness: float) -> void:` (instance, private)
  - lines 178-183: `func _duplicate_cells(cells: Array) -> Array:` (instance, private)

### `src/interaction/interaction_constants.gd`

- Identity: `InteractionConstants`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 6
- Constants:
  - line 4: `OBJECT_PICK_LAYER = 1 << 7`
  - line 5: `OBJECT_PICK_MASK = OBJECT_PICK_LAYER`
  - line 6: `OBJECT_ID_META = "ashfork_object_id"`

### `src/interaction/interaction_prompt_overlay.gd`

- Identity: `InteractionPromptOverlay`
- Extends: `CanvasLayer`
- Role: UI overlay layer
- Lines: 76
- Instantiations:
  - line 43: `Control.new()` -> `unresolved/builtin`
  - line 49: `PanelContainer.new()` -> `unresolved/builtin`
  - line 62: `MarginContainer.new()` -> `unresolved/builtin`
  - line 70: `Label.new()` -> `unresolved/builtin`
- Members:
  - line 4: `_root: Control` (private)
  - line 5: `_panel: PanelContainer` (private)
  - line 6: `_label: Label` (private)
- Methods:
  - lines 9-12: `func _init() -> void:` (instance, private)
  - lines 13-16: `func _ready() -> void:` (instance, private)
  - lines 17-23: `func show_prompt(text: String, is_error: bool = false) -> void:` (instance, public)
  - lines 24-28: `func hide_prompt() -> void:` (instance, public)
  - lines 29-33: `func is_prompt_visible() -> bool:` (instance, public)
  - lines 34-38: `func get_prompt_text() -> String:` (instance, public)
  - lines 39-76: `func _ensure_ui() -> void:` (instance, private)

### `src/interaction/object_action_menu.gd`

- Identity: `ObjectActionMenu`
- Extends: `CanvasLayer`
- Role: UI overlay layer
- Lines: 118
- Dependencies:
  - line 7: `ObjectUtilScript` preload -> `src/objects/object_util.gd`
  - line 8: `UIWindowScript` preload -> `src/ui/ui_window.gd`
- Instantiations:
  - line 63: `Control.new()` -> `unresolved/builtin`
  - line 69: `UIWindowScript.new()` -> `UIWindow`
  - line 75: `Button.new()` -> `unresolved/builtin`
  - line 81: `Button.new()` -> `unresolved/builtin`
- Signals:
  - line 4: `rotate_requested(object_id: String)`
  - line 5: `move_requested(object_id: String)`
- Constants:
  - line 7: `ObjectUtilScript = preload("res://src/objects/object_util.gd")`
  - line 8: `UIWindowScript = preload("res://src/ui/ui_window.gd")`
  - line 10: `CURSOR_OFFSET = Vector2(14.0, 14.0)`
  - line 11: `VIEWPORT_PADDING = 8.0`
- Members:
  - line 13: `_root: Control` (private)
  - line 14: `_window` (private)
  - line 15: `_rotate_button: Button` (private)
  - line 16: `_move_button: Button` (private)
  - line 17: `_selected_object_id = ""` (private)
  - line 18: `_title_text = ""` (private)
- Methods:
  - lines 21-24: `func _init() -> void:` (instance, private)
  - lines 25-28: `func _ready() -> void:` (instance, private)
  - lines 29-41: `func open_for_object(object, cursor_position: Vector2, viewport_size: Vector2) -> void:` (instance, public)
  - lines 42-45: `func close_menu() -> void:` (instance, public)
  - lines 46-49: `func get_selected_object_id() -> String:` (instance, public)
  - lines 50-53: `func get_title_text() -> String:` (instance, public)
  - lines 54-58: `func get_menu_position() -> Vector2:` (instance, public)
  - lines 59-88: `func _ensure_ui() -> void:` (instance, private)
  - lines 89-100: `func _set_menu_position(cursor_position: Vector2, viewport_size: Vector2) -> void:` (instance, private)
  - lines 101-106: `func _on_rotate_pressed() -> void:` (instance, private)
  - lines 107-112: `func _on_move_pressed() -> void:` (instance, private)
  - lines 113-118: `func _object_title(object) -> String:` (instance, private)

### `src/interaction/object_interaction_controller.gd`

- Identity: `ObjectInteractionController`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 170
- Dependencies:
  - line 4: `InteractionConstantsScript` preload -> `src/interaction/interaction_constants.gd`
  - line 5: `ObjectUtilScript` preload -> `src/objects/object_util.gd`
- Constants:
  - line 4: `InteractionConstantsScript = preload("res://src/interaction/interaction_constants.gd")`
  - line 5: `ObjectUtilScript = preload("res://src/objects/object_util.gd")`
  - line 7: `MAX_PICK_HITS = 8`
  - line 8: `PICK_RAY_LENGTH = 10000.0`
  - line 9: `CONTENTION_DISTANCE_FEET = 0.01`
- Members:
  - line 11: `_selected_object_id = ""` (private)
  - line 12: `_last_contention_warning = ""` (private)
- Methods:
  - lines 15-18: `func select_object(object_id: String) -> void:` (instance, public)
  - lines 19-22: `func clear_selection() -> void:` (instance, public)
  - lines 23-26: `func get_selected_object_id() -> String:` (instance, public)
  - lines 27-30: `func has_selection() -> bool:` (instance, public)
  - lines 31-34: `func get_last_contention_warning() -> String:` (instance, public)
  - lines 35-48: `func get_debug_snapshot(world_state = null) -> Dictionary:` (instance, public)
  - lines 49-95: `func pick_object(camera: Camera3D, cursor_position: Vector2, world_state = null) -> Dictionary:` (instance, public)
  - lines 96-145: `func resolve_pick_candidates(candidates: Array, cursor_position: Vector2 = Vector2.ZERO, log_contention: bool = true) -> Dictionary:` (instance, public)
  - lines 146-154: `func _sort_pick_candidate(left: Dictionary, right: Dictionary) -> bool:` (instance, private)
  - lines 155-164: `func _object_id_from_collider(collider) -> String:` (instance, private)
  - lines 165-170: `func _object_title(object) -> String:` (instance, private)

### `src/map/hex_grid_math.gd`

- Identity: `HexGridMath`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 213
- Constants:
  - line 4: `SQRT3 = 1.7320508075688772`
  - line 6: `DEFAULT_ROWS = 100`
  - line 7: `DEFAULT_COLUMNS = 150`
  - line 8: `DEFAULT_SIDE_LENGTH = 1.0`
  - line 9: `DEFAULT_STROKE_WIDTH = 1.0 / 12.0`
  - line 10: `DEFAULT_FOCUS_STROKE_WIDTH = 2.0 / 12.0`
  - line 11: `DEFAULT_SURFACE_LIFT = 0.01`
  - line 13: `HEX_KIND = "hex_tile"`
  - line 14: `HEX_LABEL = "Hex tile"`
- Methods:
  - lines 17-22: `static func raw_cell_center(row: int, column: int, side_length: float) -> Vector3:` (static, public)
  - lines 23-26: `static func raw_cell_corners(row: int, column: int, side_length: float) -> PackedVector3Array:` (static, public)
  - lines 27-41: `static func cell_corners(center: Vector3, side_length: float) -> PackedVector3Array:` (static, public)
  - lines 42-59: `static func grid_center_offset(rows: int, columns: int, side_length: float) -> Vector3:` (static, public)
  - lines 60-70: `static func centered_cell_center( row: int, column: int, rows: int, columns: int, side_length: float, grid_center: Vector3 ) -> Vector3:` (static, public)
  - lines 71-81: `static func centered_cell_corners( row: int, column: int, rows: int, columns: int, side_length: float, grid_center: Vector3 ) -> PackedVector3Array:` (static, public)
  - lines 82-110: `static func world_to_cell( world_position: Vector3, rows: int, columns: int, side_length: float, grid_center: Vector3 ) -> Dictionary:` (static, public)
  - lines 111-119: `static func is_cell_in_bounds(cell: Dictionary, rows: int, columns: int) -> bool:` (static, public)
  - lines 120-156: `static func neighbor_cells(cell: Dictionary, rows: int, columns: int) -> Array:` (static, public)
  - lines 157-168: `static func cell_distance(a: Dictionary, b: Dictionary) -> int:` (static, public)
  - lines 169-187: `static func cell_focus_payload( row: int, column: int, rows: int, columns: int, side_length: float, grid_center: Vector3, highlighted: bool ) -> Dictionary:` (static, public)
  - lines 188-196: `static func _offset_to_cube(cell: Dictionary) -> Vector3i:` (static, private)
  - lines 197-213: `static func _cube_round(x: float, y: float, z: float) -> Vector3i:` (static, private)

### `src/map/hex_grid_view.gd`

- Identity: `HexGridView`
- Extends: `Node3D`
- Role: 3D scene node
- Lines: 141
- Instantiations:
  - line 63: `MeshInstance3D.new()` -> `unresolved/builtin`
  - line 77: `SurfaceTool.new()` -> `unresolved/builtin`
  - line 95: `StandardMaterial3D.new()` -> `unresolved/builtin`
- Members:
  - line 4: `@export rows = HexGridMath.DEFAULT_ROWS` (public)
  - line 5: `@export columns = HexGridMath.DEFAULT_COLUMNS` (public)
  - line 6: `@export side_length = HexGridMath.DEFAULT_SIDE_LENGTH` (public)
  - line 7: `@export stroke_width = HexGridMath.DEFAULT_STROKE_WIDTH` (public)
  - line 9: `grid_center = Vector3.ZERO` (public)
  - line 11: `_base_mesh: MeshInstance3D` (private)
  - line 12: `_has_rebuilt = false` (private)
- Methods:
  - lines 15-20: `func _ready() -> void:` (instance, private)
  - lines 21-27: `func rebuild() -> void:` (instance, public)
  - lines 28-31: `func pick_cell_at_local_position(local_position: Vector3) -> Dictionary:` (instance, public)
  - lines 32-45: `func get_cell_world_position(cell: Dictionary) -> Vector3:` (instance, public)
  - lines 46-60: `func get_cell_focus_payload(cell: Dictionary, highlighted: bool) -> Dictionary:` (instance, public)
  - lines 61-67: `func _ensure_nodes() -> void:` (instance, private)
  - lines 68-71: `func _build_mesh_for_grid(thickness: float, color: Color, offset: Vector3) -> Mesh:` (instance, private)
  - lines 72-75: `func _build_mesh_for_cell(cell: Dictionary, thickness: float, color: Color, offset: Vector3) -> Mesh:` (instance, private)
  - lines 76-90: `func _build_mesh_for_cells(cells: Array, thickness: float, color: Color, offset: Vector3) -> Mesh:` (instance, private)
  - lines 91-104: `func _apply_mesh_material(mesh: Mesh, color: Color) -> void:` (instance, private)
  - lines 105-111: `func _add_hex_outline(surface_tool: SurfaceTool, corners: PackedVector3Array, thickness: float) -> void:` (instance, private)
  - lines 112-130: `func _add_edge_quad(surface_tool: SurfaceTool, start: Vector3, end: Vector3, thickness: float) -> void:` (instance, private)
  - lines 131-141: `func _all_cells() -> Array:` (instance, private)

### `src/map/map_codec.gd`

- Identity: `MapCodec`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 321
- Dependencies:
  - line 4: `HexGridMathScript` preload -> `src/map/hex_grid_math.gd`
  - line 5: `ObjectUtilScript` preload -> `src/objects/object_util.gd`
- Instantiations:
  - line 85: `JSON.new()` -> `unresolved/builtin`
- Constants:
  - line 4: `HexGridMathScript = preload("res://src/map/hex_grid_math.gd")`
  - line 5: `ObjectUtilScript = preload("res://src/objects/object_util.gd")`
  - line 7: `SCHEMA_VERSION = 1`
  - line 8: `MAP_EXTENSION = ".ashmap.json"`
  - line 9: `ROTATION_STEP_COUNT = 6`
- Methods:
  - lines 12-42: `static func encode_world( world_state, rows: int, columns: int, side_length: float ) -> Dictionary:` (static, public)
  - lines 43-51: `static func encode_world_text( world_state, rows: int, columns: int, side_length: float ) -> String:` (static, public)
  - lines 52-77: `static func load_text_into_world( text: String, world_state, rows: int, columns: int, side_length: float ) -> Dictionary:` (static, public)
  - lines 78-98: `static func decode_text( text: String, archetype_catalog, rows: int, columns: int, side_length: float ) -> Dictionary:` (static, public)
  - lines 99-155: `static func decode_map_data( data, archetype_catalog, rows: int, columns: int, side_length: float ) -> Dictionary:` (static, public)
  - lines 156-177: `static func _validate_grid( grid: Dictionary, rows: int, columns: int, side_length: float ) -> Dictionary:` (static, private)
  - lines 178-244: `static func _decode_object( object, object_index: int, archetype_catalog, rows: int, columns: int, used_ids: Dictionary, unique_archetype_ids: Dictionary ) -> Dictionary:` (static, private)
  - lines 245-265: `static func _decode_cell( cell: Dictionary, rows: int, columns: int, object_id: String ) -> Dictionary:` (static, private)
  - lines 266-283: `static func _decode_rotation_step(object_data: Dictionary, object_id: String) -> Dictionary:` (static, private)
  - lines 284-295: `static func _next_id_after(object_id: String) -> int:` (static, private)
  - lines 296-304: `static func _is_integer_value(value) -> bool:` (static, private)
  - lines 305-309: `static func _is_number_value(value) -> bool:` (static, private)
  - lines 310-316: `static func _ok(extra: Dictionary = {}) -> Dictionary:` (static, private)
  - lines 317-321: `static func _fail(message: String) -> Dictionary:` (static, private)

### `src/map/map_file_store.gd`

- Identity: `MapFileStore`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 122
- Dependencies:
  - line 4: `MapCodecScript` preload -> `src/map/map_codec.gd`
- Constants:
  - line 4: `MapCodecScript = preload("res://src/map/map_codec.gd")`
  - line 6: `DEFAULT_MAP_PATH = "res://maps/default.ashmap.json"`
  - line 7: `USER_MAP_DIR = "user://maps"`
  - line 8: `MAP_EXTENSION = MapCodecScript.MAP_EXTENSION`
- Methods:
  - lines 11-19: `static func load_default_into_world( world_state, rows: int, columns: int, side_length: float ) -> Dictionary:` (static, public)
  - lines 20-40: `static func load_user_map_into_world( map_name: String, world_state, rows: int, columns: int, side_length: float ) -> Dictionary:` (static, public)
  - lines 41-63: `static func load_path_into_world( path: String, world_state, rows: int, columns: int, side_length: float, extra: Dictionary = {} ) -> Dictionary:` (static, public)
  - lines 64-90: `static func save_user_map( map_name: String, world_state, rows: int, columns: int, side_length: float ) -> Dictionary:` (static, public)
  - lines 91-102: `static func normalize_map_name(map_name: String) -> String:` (static, public)
  - lines 103-110: `static func user_path_for_name(map_name: String) -> String:` (static, public)
  - lines 111-117: `static func _ok(extra: Dictionary = {}) -> Dictionary:` (static, private)
  - lines 118-122: `static func _fail(message: String) -> Dictionary:` (static, private)

### `src/map/map_menu.gd`

- Identity: `MapMenu`
- Extends: `CanvasLayer`
- Role: UI overlay layer
- Lines: 160
- Dependencies:
  - line 9: `UIWindowScript` preload -> `src/ui/ui_window.gd`
- Instantiations:
  - line 72: `Control.new()` -> `unresolved/builtin`
  - line 78: `ColorRect.new()` -> `unresolved/builtin`
  - line 84: `UIWindowScript.new()` -> `UIWindow`
  - line 97: `Label.new()` -> `unresolved/builtin`
  - line 103: `LineEdit.new()` -> `unresolved/builtin`
  - line 108: `HBoxContainer.new()` -> `unresolved/builtin`
  - line 128: `Label.new()` -> `unresolved/builtin`
  - line 137: `Button.new()` -> `unresolved/builtin`
- Signals:
  - line 4: `save_requested(map_name: String)`
  - line 5: `load_requested(map_name: String)`
  - line 6: `new_requested()`
  - line 7: `close_requested()`
- Constants:
  - line 9: `UIWindowScript = preload("res://src/ui/ui_window.gd")`
- Members:
  - line 11: `_root: Control` (private)
  - line 12: `_window` (private)
  - line 13: `_filename_edit: LineEdit` (private)
  - line 14: `_status_label: Label` (private)
  - line 15: `_save_button: Button` (private)
  - line 16: `_load_button: Button` (private)
  - line 17: `_new_button: Button` (private)
  - line 18: `_close_button: Button` (private)
- Methods:
  - lines 21-24: `func _init() -> void:` (instance, private)
  - lines 25-28: `func _ready() -> void:` (instance, private)
  - lines 29-34: `func open_menu() -> void:` (instance, public)
  - lines 35-38: `func close_menu() -> void:` (instance, public)
  - lines 39-43: `func set_menu_visible(visible: bool) -> void:` (instance, public)
  - lines 44-48: `func is_menu_visible() -> bool:` (instance, public)
  - lines 49-53: `func set_map_name(map_name: String) -> void:` (instance, public)
  - lines 54-58: `func get_map_name() -> String:` (instance, public)
  - lines 59-67: `func set_status(text: String, is_error: bool = false) -> void:` (instance, public)
  - lines 68-135: `func _ensure_ui() -> void:` (instance, private)
  - lines 136-142: `func _build_button(text: String) -> Button:` (instance, private)
  - lines 143-146: `func _on_filename_submitted(_text: String) -> void:` (instance, private)
  - lines 147-150: `func _on_save_pressed() -> void:` (instance, private)
  - lines 151-154: `func _on_load_pressed() -> void:` (instance, private)
  - lines 155-158: `func _on_new_pressed() -> void:` (instance, private)
  - lines 159-160: `func _on_close_pressed() -> void:` (instance, private)

### `src/modes/game_mode_controller.gd`

- Identity: `GameModeController`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 79
- Constants:
  - line 4: `MODE_HEX_INSPECTOR = "hex_inspector"`
  - line 5: `MODE_INTERACT = "interact"`
  - line 6: `MODE_PAINT = "paint"`
- Members:
  - line 8: `_modes: Array[Dictionary] = [` (private)
  - line 22: `_index = 0` (private)
- Methods:
  - lines 25-28: `func current_mode_id() -> String:` (instance, public)
  - lines 29-32: `func current_mode_label() -> String:` (instance, public)
  - lines 33-40: `func current_index() -> int:` (instance, public)
  - lines 41-44: `func mode_count() -> int:` (instance, public)
  - lines 45-48: `func is_mode(mode_id: String) -> bool:` (instance, public)
  - lines 49-56: `func cycle_next() -> String:` (instance, public)
  - lines 57-64: `func cycle_previous() -> String:` (instance, public)
  - lines 65-73: `func get_snapshot() -> Dictionary:` (instance, public)
  - lines 74-79: `func _current_mode() -> Dictionary:` (instance, private)

### `src/objects/game_object_archetype_catalog.gd`

- Identity: `GameObjectArchetypeCatalog`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 214
- Dependencies:
  - line 4: `GameObjectRecordScript` preload -> `src/objects/game_object_record.gd`
  - line 5: `ObjectVisualLibraryScript` preload -> `src/objects/object_visual_library.gd`
  - line 6: `PaintBrushPaletteScript` preload -> `src/paint/paint_brush_palette.gd`
  - line 7: `PaintBrushScript` preload -> `src/paint/paint_brush.gd`
- Instantiations:
  - line 17: `ObjectVisualLibraryScript.new()` -> `ObjectVisualLibrary`
  - line 130: `PaintBrushPaletteScript.new()` -> `PaintBrushPalette`
- Constants:
  - line 4: `GameObjectRecordScript = preload("res://src/objects/game_object_record.gd")`
  - line 5: `ObjectVisualLibraryScript = preload("res://src/objects/object_visual_library.gd")`
  - line 6: `PaintBrushPaletteScript = preload("res://src/paint/paint_brush_palette.gd")`
  - line 7: `PaintBrushScript = preload("res://src/paint/paint_brush.gd")`
  - line 9: `WALK_SPEED_FEET_PER_SECOND = 4.4`
- Members:
  - line 11: `_archetypes: Dictionary = {}` (private)
  - line 12: `_ordered_ids: Array[String] = []` (private)
  - line 13: `_visual_library` (private)
- Methods:
  - lines 16-75: `func _init(visual_library = null) -> void:` (instance, private)
  - lines 76-103: `func add_archetype( archetype_id: String, label: String, unique: bool, gender: String, visual_id: String, movable: bool = false, blocks_movement: bool = false, move_speed_feet_per_second: float = 0.0 ) -> void:` (instance, public)
  - lines 104-107: `func has_archetype(archetype_id: String) -> bool:` (instance, public)
  - lines 108-117: `func get_archetype(archetype_id: String) -> Dictionary:` (instance, public)
  - lines 118-121: `func get_visual_library():` (instance, public)
  - lines 122-128: `func ordered_ids() -> PackedStringArray:` (instance, public)
  - lines 129-135: `func create_brush_palette():` (instance, public)
  - lines 136-159: `func create_brush(archetype_id: String):` (instance, public)
  - lines 160-192: `func create_record( object_id: String, archetype_id: String, current_cell: Dictionary, instance_index: int, rotation_step: int = 0 ):` (instance, public)
  - lines 193-206: `func _visual_spec_for_archetype(archetype: Dictionary) -> Dictionary:` (instance, private)
  - lines 207-214: `func _apply_visual_spec(archetype: Dictionary, visual: Dictionary) -> void:` (instance, private)

### `src/objects/game_object_record.gd`

- Identity: `GameObjectRecord`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 92
- Instantiations:
  - line 46: `GameObjectRecord.new()` -> `GameObjectRecord`
- Constants:
  - line 4: `ROTATION_STEP_COUNT = 6`
- Members:
  - line 6: `id = ""` (public)
  - line 7: `archetype_id = ""` (public)
  - line 8: `label = ""` (public)
  - line 9: `gender = "male"` (public)
  - line 10: `visual_id = ""` (public)
  - line 11: `render_kind = ""` (public)
  - line 12: `render_size = Vector3.ONE` (public)
  - line 13: `preview_bounds_size = Vector3.ONE` (public)
  - line 14: `interaction_bounds_size = Vector3.ONE` (public)
  - line 15: `color = Color.WHITE` (public)
  - line 16: `unique = false` (public)
  - line 17: `current_cell: Dictionary = {}` (public)
  - line 18: `instance_index = 0` (public)
  - line 19: `base_yaw_degrees = 0.0` (public)
  - line 20: `rotation_step = 0` (public)
  - line 21: `movable = false` (public)
  - line 22: `blocks_movement = false` (public)
  - line 23: `move_speed_feet_per_second = 0.0` (public)
- Methods:
  - lines 26-67: `static func create( id: String, archetype_id: String, label: String, gender: String, visual_id: String, render_kind: String, render_size: Vector3, preview_bounds_size: Vector3, interaction_bounds_size: Vector3, color: Color, unique: bool, current_cell: Dictionary, instance_index: int, base_yaw_degrees: float = 0.0, rotation_step: int = 0, movable: bool = false, blocks_movement: bool = false, move_speed_feet_per_second: float = 0.0 ):` (static, public)
  - lines 68-74: `func display_name() -> String:` (instance, public)
  - lines 75-92: `func summary_text() -> String:` (instance, public)

### `src/objects/game_world_state.gd`

- Identity: `GameWorldState`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 300
- Dependencies:
  - line 4: `GameObjectArchetypeCatalogScript` preload -> `src/objects/game_object_archetype_catalog.gd`
  - line 5: `ObjectUtilScript` preload -> `src/objects/object_util.gd`
- Instantiations:
  - line 23: `GameObjectArchetypeCatalogScript.new()` -> `GameObjectArchetypeCatalog`
- Constants:
  - line 4: `GameObjectArchetypeCatalogScript = preload("res://src/objects/game_object_archetype_catalog.gd")`
  - line 5: `ObjectUtilScript = preload("res://src/objects/object_util.gd")`
  - line 7: `DEFAULT_PC_CELL = {"row": 50, "column": 75}`
  - line 8: `ROTATION_STEP_COUNT = 6`
  - line 9: `ROTATION_STEP_DEGREES = 60.0`
- Members:
  - line 11: `object_catalog` (public)
  - line 12: `brush_palette` (public)
  - line 14: `_objects_by_id: Dictionary = {}` (private)
  - line 15: `_objects_by_cell: Dictionary = {}` (private)
  - line 16: `_ordered_object_ids: Array[String] = []` (private)
  - line 17: `_unique_object_ids: Dictionary = {}` (private)
  - line 18: `_next_id = 1` (private)
  - line 19: `_paint_rotation_step = 0` (private)
- Methods:
  - lines 22-26: `func _init(archetype_catalog = null) -> void:` (instance, private)
  - lines 27-30: `func get_object_catalog():` (instance, public)
  - lines 31-34: `func get_active_brush():` (instance, public)
  - lines 35-38: `func get_active_brush_index() -> int:` (instance, public)
  - lines 39-42: `func get_brush_count() -> int:` (instance, public)
  - lines 43-46: `func cycle_brush_next():` (instance, public)
  - lines 47-50: `func cycle_brush_previous():` (instance, public)
  - lines 51-54: `func get_paint_rotation_step() -> int:` (instance, public)
  - lines 55-60: `func get_paint_yaw_degrees(brush = null) -> float:` (instance, public)
  - lines 61-66: `func set_paint_rotation_step(rotation_step: int) -> int:` (instance, public)
  - lines 67-70: `func rotate_paint_counterclockwise() -> int:` (instance, public)
  - lines 71-74: `func rotate_paint_clockwise() -> int:` (instance, public)
  - lines 75-83: `func rotate_object(object_id: String, delta_steps: int):` (instance, public)
  - lines 84-87: `func rotate_object_clockwise(object_id: String):` (instance, public)
  - lines 88-95: `func get_objects():` (instance, public)
  - lines 96-99: `func get_object(object_id: String):` (instance, public)
  - lines 100-107: `func get_object_counts() -> Dictionary:` (instance, public)
  - lines 108-111: `func get_object_count() -> int:` (instance, public)
  - lines 112-123: `func get_cell_occupants(cell: Dictionary):` (instance, public)
  - lines 124-131: `func can_move_object(object_id: String) -> bool:` (instance, public)
  - lines 132-143: `func get_blocking_occupants(cell: Dictionary, ignored_object_id: String = "") -> Array:` (instance, public)
  - lines 144-147: `func is_cell_blocked(cell: Dictionary, ignored_object_id: String = "") -> bool:` (instance, public)
  - lines 148-163: `func paint_current_brush(cell: Dictionary):` (instance, public)
  - lines 164-176: `func move_object(object_id: String, cell: Dictionary, rotation_step: int = -1):` (instance, public)
  - lines 177-191: `func get_cell_focus_summary(cell: Dictionary) -> String:` (instance, public)
  - lines 192-199: `func replace_objects(objects: Array, next_id: int = 1) -> void:` (instance, public)
  - lines 200-207: `func clear_objects() -> void:` (instance, public)
  - lines 208-231: `func _create_object_from_brush(brush, cell: Dictionary, is_unique: bool):` (instance, private)
  - lines 232-245: `func _register_object(object) -> void:` (instance, private)
  - lines 246-256: `func _add_object_to_cell(object) -> void:` (instance, private)
  - lines 257-267: `func _remove_object_from_cell(object) -> void:` (instance, private)
  - lines 268-277: `func _allocate_id(archetype_id: String) -> String:` (instance, private)
  - lines 278-285: `func _next_instance_index_for_archetype(archetype_id: String) -> int:` (instance, private)
  - lines 286-291: `func _apply_paint_rotation_to_brush(brush):` (instance, private)
  - lines 292-295: `func _normalize_rotation_step(rotation_step: int) -> int:` (instance, private)
  - lines 296-300: `func _cell_key(cell: Dictionary) -> String:` (instance, private)

### `src/objects/object_movement_controller.gd`

- Identity: `ObjectMovementController`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 136
- Dependencies:
  - line 4: `HexGridMathScript` preload -> `src/map/hex_grid_math.gd`
- Constants:
  - line 4: `HexGridMathScript = preload("res://src/map/hex_grid_math.gd")`
- Members:
  - line 6: `rows = HexGridMath.DEFAULT_ROWS` (public)
  - line 7: `columns = HexGridMath.DEFAULT_COLUMNS` (public)
  - line 8: `side_length = HexGridMath.DEFAULT_SIDE_LENGTH` (public)
  - line 9: `grid_center = Vector3.ZERO` (public)
  - line 11: `_active = false` (private)
  - line 12: `_object_id = ""` (private)
  - line 13: `_path_cells: Array = []` (private)
  - line 14: `_path_points: Array[Vector3] = []` (private)
  - line 15: `_speed_feet_per_second = 0.0` (private)
  - line 16: `_segment_index = 0` (private)
  - line 17: `_current_position = Vector3.ZERO` (private)
- Methods:
  - lines 20-26: `func configure_grid(rows_value: int, columns_value: int, side_length_value: float, grid_center_value: Vector3) -> void:` (instance, public)
  - lines 27-44: `func start(object_id: String, path_cells: Array, object_height: float, speed_feet_per_second: float) -> bool:` (instance, public)
  - lines 45-54: `func cancel() -> void:` (instance, public)
  - lines 55-99: `func update(delta: float) -> Dictionary:` (instance, public)
  - lines 100-103: `func is_active() -> bool:` (instance, public)
  - lines 104-107: `func get_object_id() -> String:` (instance, public)
  - lines 108-111: `func get_current_position() -> Vector3:` (instance, public)
  - lines 112-118: `func get_destination_cell() -> Dictionary:` (instance, public)
  - lines 119-130: `func _cell_world_position(cell: Dictionary, object_height: float) -> Vector3:` (instance, private)
  - lines 131-136: `func _duplicate_cells(cells: Array) -> Array:` (instance, private)

### `src/objects/object_util.gd`

- Identity: `ObjectUtil`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 16
- Methods:
  - lines 5-16: `static func value(source, key: String, fallback = null):` (static, public)

### `src/objects/object_visual_library.gd`

- Identity: `ObjectVisualLibrary`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 92
- Constants:
  - line 4: `RENDER_KIND_BOX_PLACEHOLDER = "box_placeholder"`
  - line 5: `VISUAL_MISSING = "missing_visual"`
  - line 6: `SQRT3 = 1.7320508075688772`
  - line 8: `WALL_COLOR = Color(0.64, 0.48, 0.30)`
  - line 9: `OBSTACLE_COLOR = Color(0.48, 0.18, 0.12)`
- Members:
  - line 11: `_specs: Dictionary = {}` (private)
- Methods:
  - lines 14-53: `func _init() -> void:` (instance, private)
  - lines 54-83: `func add_box_visual( visual_id: String, render_size: Vector3, color: Color, base_yaw_degrees: float = 0.0, preview_bounds_size: Vector3 = Vector3.ZERO, interaction_bounds_size: Vector3 = Vector3.ZERO ) -> void:` (instance, public)
  - lines 84-87: `func has_visual(visual_id: String) -> bool:` (instance, public)
  - lines 88-92: `func get_spec(visual_id: String) -> Dictionary:` (instance, public)

### `src/objects/painted_object_view.gd`

- Identity: `PaintedObjectView`
- Extends: `Node3D`
- Role: 3D scene node
- Lines: 89
- Dependencies:
  - line 4: `InteractionConstantsScript` preload -> `src/interaction/interaction_constants.gd`
  - line 5: `ObjectUtilScript` preload -> `src/objects/object_util.gd`
  - line 6: `ObjectVisualLibraryScript` preload -> `src/objects/object_visual_library.gd`
- Instantiations:
  - line 37: `MeshInstance3D.new()` -> `unresolved/builtin`
  - line 42: `Area3D.new()` -> `unresolved/builtin`
  - line 48: `CollisionShape3D.new()` -> `unresolved/builtin`
  - line 67: `BoxMesh.new()` -> `unresolved/builtin`
  - line 71: `StandardMaterial3D.new()` -> `unresolved/builtin`
  - line 81: `BoxShape3D.new()` -> `unresolved/builtin`
- Constants:
  - line 4: `InteractionConstantsScript = preload("res://src/interaction/interaction_constants.gd")`
  - line 5: `ObjectUtilScript = preload("res://src/objects/object_util.gd")`
  - line 6: `ObjectVisualLibraryScript = preload("res://src/objects/object_visual_library.gd")`
- Members:
  - line 8: `_mesh_instance: MeshInstance3D` (private)
  - line 9: `_pick_area: Area3D` (private)
  - line 10: `_pick_shape: CollisionShape3D` (private)
  - line 11: `_object` (private)
- Methods:
  - lines 14-17: `func _ready() -> void:` (instance, private)
  - lines 18-23: `func configure(object) -> void:` (instance, public)
  - lines 24-28: `func update_visual_and_pick_shape() -> void:` (instance, public)
  - lines 29-32: `func set_world_position(world_position: Vector3) -> void:` (instance, public)
  - lines 33-52: `func _ensure_nodes() -> void:` (instance, private)
  - lines 53-61: `func _apply_object() -> void:` (instance, private)
  - lines 62-76: `func _apply_mesh() -> void:` (instance, private)
  - lines 77-85: `func _apply_pick_area() -> void:` (instance, private)
  - lines 86-89: `func _object_yaw_degrees() -> float:` (instance, private)

### `src/objects/world_object_layer.gd`

- Identity: `WorldObjectLayer`
- Extends: `Node3D`
- Role: 3D scene node
- Lines: 75
- Dependencies:
  - line 4: `PaintedObjectViewScript` preload -> `src/objects/painted_object_view.gd`
  - line 5: `HexGridMathScript` preload -> `src/map/hex_grid_math.gd`
  - line 6: `ObjectUtilScript` preload -> `src/objects/object_util.gd`
- Instantiations:
  - line 47: `PaintedObjectViewScript.new()` -> `PaintedObjectView`
- Constants:
  - line 4: `PaintedObjectViewScript = preload("res://src/objects/painted_object_view.gd")`
  - line 5: `HexGridMathScript = preload("res://src/map/hex_grid_math.gd")`
  - line 6: `ObjectUtilScript = preload("res://src/objects/object_util.gd")`
- Members:
  - line 8: `rows = HexGridMath.DEFAULT_ROWS` (public)
  - line 9: `columns = HexGridMath.DEFAULT_COLUMNS` (public)
  - line 10: `side_length = HexGridMath.DEFAULT_SIDE_LENGTH` (public)
  - line 11: `grid_center = Vector3.ZERO` (public)
  - line 13: `_views_by_id: Dictionary = {}` (private)
- Methods:
  - lines 16-27: `func sync_from_state(world_state) -> void:` (instance, public)
  - lines 28-34: `func configure_grid(rows_value: int, columns_value: int, side_length_value: float, grid_center_value: Vector3) -> void:` (instance, public)
  - lines 35-42: `func set_object_world_position(object_id: String, world_position: Vector3) -> void:` (instance, public)
  - lines 43-64: `func _upsert_object_view(object) -> void:` (instance, private)
  - lines 65-75: `func _cleanup_missing_views(live_ids: Dictionary) -> void:` (instance, private)

### `src/paint/outline_mesh_builder.gd`

- Identity: `OutlineMeshBuilder`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 53
- Methods:
  - lines 4-25: `static func box_edge_specs(size: Vector3, thickness: float) -> Array:` (static, public)
  - lines 26-35: `static func _add_x_edge_specs(specs: Array, start: Vector3, end: Vector3, thickness: float) -> void:` (static, private)
  - lines 36-45: `static func _add_z_edge_specs(specs: Array, start: Vector3, end: Vector3, thickness: float) -> void:` (static, private)
  - lines 46-53: `static func _add_y_edge_specs(specs: Array, start: Vector3, end: Vector3, thickness: float) -> void:` (static, private)

### `src/paint/paint_brush.gd`

- Identity: `PaintBrush`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 54
- Instantiations:
  - line 38: `PaintBrush.new()` -> `PaintBrush`
- Members:
  - line 4: `archetype_id = ""` (public)
  - line 5: `label = ""` (public)
  - line 6: `unique = false` (public)
  - line 7: `gender = "male"` (public)
  - line 8: `visual_id = ""` (public)
  - line 9: `render_kind = ""` (public)
  - line 10: `render_size = Vector3.ONE` (public)
  - line 11: `preview_bounds_size = Vector3.ONE` (public)
  - line 12: `interaction_bounds_size = Vector3.ONE` (public)
  - line 13: `color = Color.WHITE` (public)
  - line 14: `base_yaw_degrees = 0.0` (public)
  - line 15: `rotation_step = 0` (public)
  - line 16: `movable = false` (public)
  - line 17: `blocks_movement = false` (public)
  - line 18: `move_speed_feet_per_second = 0.0` (public)
- Methods:
  - lines 21-54: `static func create( archetype_id: String, label: String, unique: bool, gender: String, visual_id: String, render_kind: String, render_size: Vector3, preview_bounds_size: Vector3, interaction_bounds_size: Vector3, color: Color, base_yaw_degrees: float = 0.0, rotation_step: int = 0, movable: bool = false, blocks_movement: bool = false, move_speed_feet_per_second: float = 0.0 ):` (static, public)

### `src/paint/paint_brush_palette.gd`

- Identity: `PaintBrushPalette`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 66
- Members:
  - line 4: `_brushes: Array = []` (private)
  - line 5: `_index = 0` (private)
- Methods:
  - lines 8-14: `func add_brush(brush) -> void:` (instance, public)
  - lines 15-18: `func is_empty() -> bool:` (instance, public)
  - lines 19-22: `func count() -> int:` (instance, public)
  - lines 23-30: `func current_brush():` (instance, public)
  - lines 31-38: `func current_index() -> int:` (instance, public)
  - lines 39-42: `func cycle_next():` (instance, public)
  - lines 43-46: `func cycle_previous():` (instance, public)
  - lines 47-53: `func brush_labels() -> PackedStringArray:` (instance, public)
  - lines 54-60: `func get_brush_at(index: int):` (instance, public)
  - lines 61-66: `func _cycle(step: int):` (instance, private)

### `src/paint/paint_preview_view.gd`

- Identity: `PaintPreviewView`
- Extends: `Node3D`
- Role: 3D scene node
- Lines: 153
- Dependencies:
  - line 4: `OutlineMeshBuilderScript` preload -> `src/paint/outline_mesh_builder.gd`
  - line 5: `ObjectUtilScript` preload -> `src/objects/object_util.gd`
  - line 6: `ObjectVisualLibraryScript` preload -> `src/objects/object_visual_library.gd`
- Instantiations:
  - line 50: `MeshInstance3D.new()` -> `unresolved/builtin`
  - line 59: `BoxMesh.new()` -> `unresolved/builtin`
  - line 63: `StandardMaterial3D.new()` -> `unresolved/builtin`
  - line 77: `MeshInstance3D.new()` -> `unresolved/builtin`
  - line 85: `BoxMesh.new()` -> `unresolved/builtin`
  - line 90: `StandardMaterial3D.new()` -> `unresolved/builtin`
  - line 105: `MeshInstance3D.new()` -> `unresolved/builtin`
  - line 111: `MeshInstance3D.new()` -> `unresolved/builtin`
  - line 118: `StandardMaterial3D.new()` -> `unresolved/builtin`
  - line 127: `CylinderMesh.new()` -> `unresolved/builtin`
  - line 138: `CylinderMesh.new()` -> `unresolved/builtin`
- Constants:
  - line 4: `OutlineMeshBuilderScript = preload("res://src/paint/outline_mesh_builder.gd")`
  - line 5: `ObjectUtilScript = preload("res://src/objects/object_util.gd")`
  - line 6: `ObjectVisualLibraryScript = preload("res://src/objects/object_visual_library.gd")`
- Members:
  - line 8: `@export stroke_thickness = HexGridMath.DEFAULT_STROKE_WIDTH` (public)
  - line 9: `@export preview_alpha = 0.5` (public)
  - line 11: `_preview_mesh: MeshInstance3D` (private)
  - line 12: `_edge_nodes: Array[MeshInstance3D] = []` (private)
  - line 13: `_active_brush` (private)
  - line 14: `_arrow_shaft: MeshInstance3D` (private)
  - line 15: `_arrow_head: MeshInstance3D` (private)
- Methods:
  - lines 18-31: `func set_preview(brush, world_position: Vector3) -> void:` (instance, public)
  - lines 32-43: `func hide_preview() -> void:` (instance, public)
  - lines 44-47: `func clear_rotation() -> void:` (instance, public)
  - lines 48-72: `func _ensure_preview_mesh(brush) -> void:` (instance, private)
  - lines 73-102: `func _ensure_edges(brush) -> void:` (instance, private)
  - lines 103-116: `func _ensure_arrow() -> void:` (instance, private)
  - lines 117-149: `func _apply_arrow(brush_size: Vector3) -> void:` (instance, private)
  - lines 150-153: `func _brush_yaw_degrees(brush) -> float:` (instance, private)

### `src/pathing/hex_pathfinder.gd`

- Identity: `HexPathfinder`
- Extends: `RefCounted`
- Role: state/service/helper
- Lines: 107
- Dependencies:
  - line 4: `HexGridMathScript` preload -> `src/map/hex_grid_math.gd`
- Constants:
  - line 4: `HexGridMathScript = preload("res://src/map/hex_grid_math.gd")`
- Methods:
  - lines 7-69: `static func find_path( start_cell: Dictionary, destination_cell: Dictionary, world_state, ignored_object_id: String = "", rows: int = HexGridMath.DEFAULT_ROWS, columns: int = HexGridMath.DEFAULT_COLUMNS ) -> Array:` (static, public)
  - lines 70-85: `static func _lowest_score_key(open_keys: Array[String], g_score: Dictionary, cells_by_key: Dictionary, destination: Dictionary) -> String:` (static, private)
  - lines 86-98: `static func _reconstruct_path(came_from: Dictionary, cells_by_key: Dictionary, current_key: String) -> Array:` (static, private)
  - lines 99-105: `static func _normalized_cell(cell: Dictionary) -> Dictionary:` (static, private)
  - lines 106-107: `static func _cell_key(cell: Dictionary) -> String:` (static, private)

### `src/ui/ui_window.gd`

- Identity: `UIWindow`
- Extends: `PanelContainer`
- Role: UI control
- Lines: 56
- Instantiations:
  - line 36: `MarginContainer.new()` -> `unresolved/builtin`
  - line 44: `VBoxContainer.new()` -> `unresolved/builtin`
  - line 48: `Label.new()` -> `unresolved/builtin`
  - line 54: `VBoxContainer.new()` -> `unresolved/builtin`
- Members:
  - line 4: `_margin: MarginContainer` (private)
  - line 5: `_layout: VBoxContainer` (private)
  - line 6: `_title_label: Label` (private)
  - line 7: `_content: VBoxContainer` (private)
- Methods:
  - lines 10-14: `func _init(title: String = "Window") -> void:` (instance, private)
  - lines 15-18: `func _ready() -> void:` (instance, private)
  - lines 19-23: `func set_title(title: String) -> void:` (instance, public)
  - lines 24-28: `func get_content_container() -> VBoxContainer:` (instance, public)
  - lines 29-56: `func _ensure_ui() -> void:` (instance, private)
