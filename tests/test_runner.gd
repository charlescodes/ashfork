extends SceneTree

const CameraRigScript := preload("res://src/camera/camera_rig.gd")
const CameraStateScript := preload("res://src/camera/camera_state.gd")
const DebugOverlayScript := preload("res://src/debug/debug_overlay.gd")
const DebugOverlayFormatterScript := preload("res://src/debug/debug_overlay_formatter.gd")
const GameModeControllerScript := preload("res://src/modes/game_mode_controller.gd")
const GameObjectArchetypeCatalogScript := preload("res://src/objects/game_object_archetype_catalog.gd")
const GameWorldStateScript := preload("res://src/objects/game_world_state.gd")
const HexInteractionOverlayScript := preload("res://src/interaction/hex_interaction_overlay.gd")
const HexGridMathScript := preload("res://src/map/hex_grid_math.gd")
const HexPathfinderScript := preload("res://src/pathing/hex_pathfinder.gd")
const InteractionConstantsScript := preload("res://src/interaction/interaction_constants.gd")
const InteractionPromptOverlayScript := preload("res://src/interaction/interaction_prompt_overlay.gd")
const MapCodecScript := preload("res://src/map/map_codec.gd")
const MapFileStoreScript := preload("res://src/map/map_file_store.gd")
const ObjectActionMenuScript := preload("res://src/interaction/object_action_menu.gd")
const ObjectInteractionControllerScript := preload("res://src/interaction/object_interaction_controller.gd")
const ObjectMovementControllerScript := preload("res://src/objects/object_movement_controller.gd")
const ObjectUtilScript := preload("res://src/objects/object_util.gd")
const ObjectVisualLibraryScript := preload("res://src/objects/object_visual_library.gd")
const PaintedObjectViewScript := preload("res://src/objects/painted_object_view.gd")
const PaintBrushScript := preload("res://src/paint/paint_brush.gd")
const PaintBrushPaletteScript := preload("res://src/paint/paint_brush_palette.gd")
const PaintPreviewViewScript := preload("res://src/paint/paint_preview_view.gd")

var _failures := 0


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	_test_grid_centers_round_trip()
	_test_grid_world_to_cell_rejects_outside_area()
	_test_cell_focus_payload_contains_metadata()
	_test_camera_state_steps()
	_test_camera_pan_speed_multiplier()
	_test_mode_controller_cycles()
	_test_visual_library_specs()
	_test_hex_interaction_overlay_focus()
	_test_hex_neighbors_and_distance()
	_test_pathfinder_paths()
	_test_brush_palette_cycles()
	_test_object_archetype_catalog()
	_test_default_map_loads_pc_only()
	_test_world_occupancy_and_unique_pc()
	_test_world_movement_blocking()
	_test_paint_rotation_state()
	_test_world_object_rotation_state()
	_test_map_codec_round_trip()
	_test_map_codec_defaults_missing_rotation()
	_test_map_validation_failures_keep_world_unchanged()
	_test_user_map_save_and_load()
	_test_painted_object_view_applies_rotation()
	_test_paint_preview_locked_rotation_and_arrow()
	_test_object_interaction_controller_candidates()
	_test_object_action_menu()
	_test_object_movement_controller()
	_test_interaction_prompt_overlay()
	_test_overlay_formatter()
	_test_debug_overlay_windows()
	_test_main_scene_loads()

	if _failures == 0:
		print("All tests passed.")
	else:
		push_error("%d test(s) failed." % _failures)

	quit(_failures)


func _test_grid_centers_round_trip() -> void:
	var rows := HexGridMathScript.DEFAULT_ROWS
	var columns := HexGridMathScript.DEFAULT_COLUMNS
	var side_length := HexGridMathScript.DEFAULT_SIDE_LENGTH
	var grid_center := HexGridMathScript.grid_center_offset(rows, columns, side_length)

	var origin_cell := HexGridMathScript.world_to_cell(
		HexGridMathScript.centered_cell_center(0, 0, rows, columns, side_length, grid_center),
		rows,
		columns,
		side_length,
		grid_center
	)
	_assert_cell_equal(origin_cell, 0, 0, "top-left cell round trip")

	var far_cell := HexGridMathScript.world_to_cell(
		HexGridMathScript.centered_cell_center(99, 149, rows, columns, side_length, grid_center),
		rows,
		columns,
		side_length,
		grid_center
	)
	_assert_cell_equal(far_cell, 99, 149, "bottom-right cell round trip")

	var step_x := HexGridMathScript.centered_cell_center(0, 1, rows, columns, side_length, grid_center) - HexGridMathScript.centered_cell_center(0, 0, rows, columns, side_length, grid_center)
	var step_z := HexGridMathScript.centered_cell_center(1, 0, rows, columns, side_length, grid_center) - HexGridMathScript.centered_cell_center(0, 0, rows, columns, side_length, grid_center)

	_assert_vector3_approx(step_x, Vector3(HexGridMathScript.SQRT3, 0.0, 0.0), 0.0001, "horizontal hex step")
	_assert_vector3_approx(step_z, Vector3(HexGridMathScript.SQRT3 * 0.5, 0.0, 1.5), 0.0001, "row hex step")


func _test_grid_world_to_cell_rejects_outside_area() -> void:
	var rows := HexGridMathScript.DEFAULT_ROWS
	var columns := HexGridMathScript.DEFAULT_COLUMNS
	var side_length := HexGridMathScript.DEFAULT_SIDE_LENGTH
	var grid_center := HexGridMathScript.grid_center_offset(rows, columns, side_length)

	var outside := HexGridMathScript.world_to_cell(Vector3(-999.0, 0.0, -999.0), rows, columns, side_length, grid_center)
	_assert_true(outside.is_empty(), "outside point should not resolve to a cell")


func _test_cell_focus_payload_contains_metadata() -> void:
	var rows := HexGridMathScript.DEFAULT_ROWS
	var columns := HexGridMathScript.DEFAULT_COLUMNS
	var side_length := HexGridMathScript.DEFAULT_SIDE_LENGTH
	var grid_center := HexGridMathScript.grid_center_offset(rows, columns, side_length)
	var payload := HexGridMathScript.cell_focus_payload(12, 34, rows, columns, side_length, grid_center, true)

	_assert_equal(payload.get("kind"), HexGridMathScript.HEX_KIND, "cell focus kind")
	_assert_equal(payload.get("label"), HexGridMathScript.HEX_LABEL, "cell focus label")
	_assert_equal(payload.get("row"), 12, "cell focus row")
	_assert_equal(payload.get("column"), 34, "cell focus column")
	_assert_equal(payload.get("highlighted"), true, "cell focus highlight flag")


func _test_camera_state_steps() -> void:
	var state := CameraStateScript.new()

	_assert_float_equal(state.height_feet, 15.0, 0.0001, "default height")
	_assert_float_equal(state.pitch_degrees, 45.0, 0.0001, "default pitch")

	state.nudge_height(-1.0)
	_assert_float_equal(state.height_feet, 14.0, 0.0001, "height decreases by one foot")
	state.nudge_height(-100.0)
	_assert_float_equal(state.height_feet, CameraStateScript.MIN_HEIGHT_FEET, 0.0001, "height clamps at minimum")

	state.nudge_pitch(1.0)
	_assert_float_equal(state.pitch_degrees, 46.0, 0.0001, "pitch increases by one degree")
	state.nudge_pitch(-100.0)
	_assert_float_equal(state.pitch_degrees, CameraStateScript.MIN_PITCH_DEGREES, 0.0001, "pitch clamps at minimum")


func _test_camera_pan_speed_multiplier() -> void:
	var full_rig := CameraRigScript.new()
	var half_rig := CameraRigScript.new()

	full_rig.pan(Vector2(10.0, 0.0), 1.0)
	half_rig.pan(Vector2(10.0, 0.0), 0.5)

	var full_position: Vector3 = ObjectUtilScript.value(full_rig.get("state"), "position", Vector3.ZERO)
	var half_position: Vector3 = ObjectUtilScript.value(half_rig.get("state"), "position", Vector3.ZERO)

	_assert_vector3_approx(half_position, full_position * 0.5, 0.0001, "half-speed pan should move half as far")
	full_rig.free()
	half_rig.free()


func _test_mode_controller_cycles() -> void:
	var controller := GameModeControllerScript.new()

	_assert_equal(controller.current_mode_id(), GameModeControllerScript.MODE_HEX_INSPECTOR, "mode controller starts in inspector")
	_assert_equal(controller.current_mode_label(), "Hex Tile Inspector", "inspector mode label")
	_assert_equal(controller.mode_count(), 3, "mode controller has inspector, interact, and paint")

	var snapshot: Dictionary = controller.get_snapshot()
	_assert_equal(snapshot.get("mode_id"), GameModeControllerScript.MODE_HEX_INSPECTOR, "mode snapshot includes id")
	_assert_equal(snapshot.get("index"), 0, "mode snapshot starts at index zero")
	_assert_equal(snapshot.get("count"), 3, "mode snapshot includes count")

	_assert_equal(controller.cycle_next(), GameModeControllerScript.MODE_INTERACT, "apostrophe cycle advances to interact")
	_assert_equal(controller.cycle_next(), GameModeControllerScript.MODE_PAINT, "apostrophe cycle advances to paint")
	_assert_equal(controller.cycle_next(), GameModeControllerScript.MODE_HEX_INSPECTOR, "mode cycling wraps to inspector")
	_assert_equal(controller.cycle_previous(), GameModeControllerScript.MODE_PAINT, "reverse cycling wraps to paint")


func _test_visual_library_specs() -> void:
	var library := ObjectVisualLibraryScript.new()
	var pc: Dictionary = library.get_spec("pc")
	_assert_equal(pc.get("visual_id"), "pc", "PC visual id")
	_assert_equal(pc.get("render_kind"), ObjectVisualLibraryScript.RENDER_KIND_BOX_PLACEHOLDER, "PC render kind")
	_assert_vector3_approx(pc.get("render_size"), Vector3(2.0, 6.0, 2.0), 0.0001, "PC render size")
	_assert_vector3_approx(pc.get("preview_bounds_size"), Vector3(2.0, 6.0, 2.0), 0.0001, "PC preview bounds")
	_assert_vector3_approx(pc.get("interaction_bounds_size"), Vector3(2.0, 6.0, 2.0), 0.0001, "PC interaction bounds")

	var missing: Dictionary = library.get_spec("unknown_visual")
	_assert_equal(missing.get("visual_id"), ObjectVisualLibraryScript.VISUAL_MISSING, "unknown visual falls back to missing visual")
	_assert_vector3_approx(missing.get("render_size"), Vector3.ONE, 0.0001, "missing visual render size")
	_assert_color_approx(missing.get("color"), Color(1.0, 0.0, 0.0), 0.0001, "missing visual is red")

	var obstacle: Dictionary = library.get_spec("obstacle")
	_assert_equal(obstacle.get("visual_id"), "obstacle", "obstacle visual id")
	_assert_vector3_approx(obstacle.get("render_size"), Vector3(1.6, 3.0, 1.6), 0.0001, "obstacle render size")


func _test_hex_interaction_overlay_focus() -> void:
	var overlay := HexInteractionOverlayScript.new()
	overlay.configure_grid(
		HexGridMathScript.DEFAULT_ROWS,
		HexGridMathScript.DEFAULT_COLUMNS,
		HexGridMathScript.DEFAULT_SIDE_LENGTH,
		HexGridMathScript.grid_center_offset(
			HexGridMathScript.DEFAULT_ROWS,
			HexGridMathScript.DEFAULT_COLUMNS,
			HexGridMathScript.DEFAULT_SIDE_LENGTH
		)
	)
	overlay.set_focused_cell({"row": 4, "column": 5})
	_assert_equal(overlay.get_focused_cell().get("row"), 4, "overlay stores focused row")
	_assert_equal(overlay.get_focused_cell().get("column"), 5, "overlay stores focused column")
	overlay.set_path_cells([
		{"row": 4, "column": 5},
		{"row": 4, "column": 6},
		{"row": 5, "column": 6},
	])
	_assert_equal(overlay.get_path_cells().size(), 3, "overlay stores path cells")
	overlay.clear_path()
	_assert_equal(overlay.get_path_cells().size(), 0, "overlay clears path cells")
	overlay.clear_focused_cell()
	_assert_true(overlay.get_focused_cell().is_empty(), "overlay clears focused cell")
	overlay.free()


func _test_hex_neighbors_and_distance() -> void:
	var even_neighbors: Array = HexGridMathScript.neighbor_cells({"row": 4, "column": 4}, 10, 10)
	_assert_true(_cell_array_has(even_neighbors, {"row": 3, "column": 3}), "even row includes northwest")
	_assert_true(_cell_array_has(even_neighbors, {"row": 5, "column": 4}), "even row includes southeast")
	_assert_equal(even_neighbors.size(), 6, "middle even cell has six neighbors")

	var odd_neighbors: Array = HexGridMathScript.neighbor_cells({"row": 5, "column": 4}, 10, 10)
	_assert_true(_cell_array_has(odd_neighbors, {"row": 4, "column": 5}), "odd row includes northeast")
	_assert_true(_cell_array_has(odd_neighbors, {"row": 6, "column": 4}), "odd row includes southwest")
	_assert_equal(odd_neighbors.size(), 6, "middle odd cell has six neighbors")

	var corner_neighbors: Array = HexGridMathScript.neighbor_cells({"row": 0, "column": 0}, 10, 10)
	_assert_equal(corner_neighbors.size(), 2, "corner cell has in-bounds neighbors only")
	_assert_equal(HexGridMathScript.cell_distance({"row": 4, "column": 4}, {"row": 4, "column": 7}), 3, "cell distance across row")
	_assert_equal(HexGridMathScript.cell_distance({"row": 4, "column": 4}, {"row": 6, "column": 5}), 2, "cell distance across diagonal")


func _test_pathfinder_paths() -> void:
	var empty_world := GameWorldStateScript.new()
	empty_world.clear_objects()
	var straight: Array = HexPathfinderScript.find_path(
		{"row": 3, "column": 3},
		{"row": 3, "column": 6},
		empty_world,
		"",
		10,
		10
	)
	_assert_equal(straight.size(), 4, "straight path includes source and destination")
	_assert_cell_equal(straight[0], 3, 3, "straight path starts at source")
	_assert_cell_equal(straight[straight.size() - 1], 3, 6, "straight path ends at destination")

	var blocked_world := GameWorldStateScript.new()
	blocked_world.clear_objects()
	_paint_archetype(blocked_world, "wall_long", {"row": 3, "column": 4})
	_paint_archetype(blocked_world, "wall_long", {"row": 3, "column": 5})
	var routed: Array = HexPathfinderScript.find_path(
		{"row": 3, "column": 3},
		{"row": 3, "column": 6},
		blocked_world,
		"",
		10,
		10
	)
	_assert_true(routed.size() > 4, "pathfinder routes around blocking cells")
	_assert_equal(_path_has_cell(routed, {"row": 3, "column": 4}), false, "path avoids first blocker")
	_assert_equal(_path_has_cell(routed, {"row": 3, "column": 5}), false, "path avoids second blocker")

	_paint_archetype(blocked_world, "wall_short", {"row": 3, "column": 6})
	var blocked_destination: Array = HexPathfinderScript.find_path(
		{"row": 3, "column": 3},
		{"row": 3, "column": 6},
		blocked_world,
		"",
		10,
		10
	)
	_assert_equal(blocked_destination.size(), 0, "blocked destination has no path")

	var pc = _paint_archetype(blocked_world, "pc", {"row": 2, "column": 2})
	var source_path: Array = HexPathfinderScript.find_path(
		ObjectUtilScript.value(pc, "current_cell", {}),
		ObjectUtilScript.value(pc, "current_cell", {}),
		blocked_world,
		str(ObjectUtilScript.value(pc, "id", "")),
		10,
		10
	)
	_assert_equal(source_path.size(), 1, "source cell is allowed for moving object")


func _test_brush_palette_cycles() -> void:
	var palette := PaintBrushPaletteScript.new()
	var pc: Variant = _make_brush("pc", "PC", true)
	var npc: Variant = _make_brush("npc", "NPC", false)
	palette.add_brush(pc)
	palette.add_brush(npc)

	_assert_equal(ObjectUtilScript.value(palette.current_brush(), "label", ""), "PC", "palette starts at first brush")
	_assert_equal(ObjectUtilScript.value(palette.cycle_next(), "label", ""), "NPC", "palette cycles forward")
	_assert_equal(ObjectUtilScript.value(palette.cycle_next(), "label", ""), "PC", "palette wraps forward")
	_assert_equal(ObjectUtilScript.value(palette.cycle_previous(), "label", ""), "NPC", "palette cycles backward")


func _test_object_archetype_catalog() -> void:
	var catalog := GameObjectArchetypeCatalogScript.new()
	_assert_true(catalog.has_archetype("pc"), "catalog should include PC archetype")
	_assert_true(catalog.has_archetype("npc"), "catalog should include NPC archetype")
	_assert_true(catalog.has_archetype("wall_long"), "catalog should include long wall archetype")
	_assert_true(catalog.has_archetype("wall_medium"), "catalog should include medium wall archetype")
	_assert_true(catalog.has_archetype("wall_short"), "catalog should include short wall archetype")
	_assert_true(catalog.has_archetype("obstacle"), "catalog should include obstacle archetype")

	var pc: Dictionary = catalog.get_archetype("pc")
	_assert_equal(pc.get("label"), "PC", "PC archetype label")
	_assert_equal(pc.get("unique"), true, "PC archetype is unique")
	_assert_equal(pc.get("visual_id"), "pc", "PC archetype references PC visual")
	_assert_equal(pc.get("movable"), true, "PC is movable")
	_assert_equal(pc.get("blocks_movement"), false, "PC does not block movement")
	_assert_float_equal(float(pc.get("move_speed_feet_per_second")), 4.4, 0.0001, "PC move speed")

	var npc: Dictionary = catalog.get_archetype("npc")
	_assert_equal(npc.get("movable"), true, "NPC is movable")
	_assert_equal(npc.get("blocks_movement"), false, "NPC does not block movement")

	var long_wall: Dictionary = catalog.get_archetype("wall_long")
	_assert_equal(long_wall.get("label"), "Long Wall", "long wall label")
	_assert_equal(long_wall.get("unique"), false, "long wall is not unique")
	_assert_equal(long_wall.get("gender"), "", "long wall has no character gender")
	_assert_equal(long_wall.get("visual_id"), "wall_long", "long wall visual id")
	_assert_vector3_approx(long_wall.get("render_size"), Vector3(0.5, 8.0, 2.0), 0.0001, "long wall dimensions")
	_assert_color_approx(long_wall.get("color"), Color(0.64, 0.48, 0.30), 0.0001, "long wall color")
	_assert_float_equal(float(long_wall.get("base_yaw_degrees")), 0.0, 0.0001, "long wall base yaw")
	_assert_equal(long_wall.get("blocks_movement"), true, "long wall blocks movement")

	var medium_wall: Dictionary = catalog.get_archetype("wall_medium")
	_assert_equal(medium_wall.get("label"), "Medium Wall", "medium wall label")
	_assert_equal(medium_wall.get("unique"), false, "medium wall is not unique")
	_assert_equal(medium_wall.get("gender"), "", "medium wall has no character gender")
	_assert_equal(medium_wall.get("visual_id"), "wall_medium", "medium wall visual id")
	_assert_vector3_approx(medium_wall.get("render_size"), Vector3(0.5, 8.0, 1.0 + HexGridMathScript.SQRT3 * 0.5), 0.0001, "medium wall dimensions")
	_assert_color_approx(medium_wall.get("color"), Color(0.64, 0.48, 0.30), 0.0001, "medium wall color")
	_assert_float_equal(float(medium_wall.get("base_yaw_degrees")), 15.0, 0.0001, "medium wall base yaw")
	_assert_equal(medium_wall.get("blocks_movement"), true, "medium wall blocks movement")

	var short_wall: Dictionary = catalog.get_archetype("wall_short")
	_assert_equal(short_wall.get("label"), "Short Wall", "short wall label")
	_assert_equal(short_wall.get("unique"), false, "short wall is not unique")
	_assert_equal(short_wall.get("gender"), "", "short wall has no character gender")
	_assert_equal(short_wall.get("visual_id"), "wall_short", "short wall visual id")
	_assert_vector3_approx(short_wall.get("render_size"), Vector3(0.5, 8.0, HexGridMathScript.SQRT3), 0.0001, "short wall dimensions")
	_assert_color_approx(short_wall.get("color"), Color(0.64, 0.48, 0.30), 0.0001, "short wall color")
	_assert_float_equal(float(short_wall.get("base_yaw_degrees")), 90.0, 0.0001, "short wall base yaw")
	_assert_equal(short_wall.get("blocks_movement"), true, "short wall blocks movement")

	var obstacle: Dictionary = catalog.get_archetype("obstacle")
	_assert_equal(obstacle.get("label"), "Obstacle", "obstacle label")
	_assert_equal(obstacle.get("movable"), false, "obstacle is not movable")
	_assert_equal(obstacle.get("blocks_movement"), true, "obstacle blocks movement")

	var palette = catalog.create_brush_palette()
	_assert_equal(ObjectUtilScript.value(palette.current_brush(), "archetype_id", ""), "pc", "catalog palette starts with PC")
	_assert_equal(ObjectUtilScript.value(palette.cycle_next(), "archetype_id", ""), "npc", "catalog palette includes NPC")
	_assert_equal(ObjectUtilScript.value(palette.cycle_next(), "archetype_id", ""), "wall_long", "catalog palette includes long wall")
	_assert_equal(ObjectUtilScript.value(palette.cycle_next(), "archetype_id", ""), "wall_medium", "catalog palette includes medium wall")
	_assert_equal(ObjectUtilScript.value(palette.cycle_next(), "archetype_id", ""), "wall_short", "catalog palette includes short wall")
	_assert_equal(ObjectUtilScript.value(palette.cycle_next(), "archetype_id", ""), "obstacle", "catalog palette includes obstacle")


func _test_default_map_loads_pc_only() -> void:
	var world = _make_default_world()
	_assert_equal(world.get_object_count(), 1, "default map has one object")
	_assert_equal(world.get_object_counts().get("pc", 0), 1, "default map has one PC")
	_assert_equal(world.get_object_counts().get("npc", 0), 0, "default map has no NPC")
	_assert_equal(world.get_cell_occupants(GameWorldStateScript.DEFAULT_PC_CELL).size(), 1, "default PC occupies default cell")


func _test_world_occupancy_and_unique_pc() -> void:
	var world = _make_default_world()
	var pc_count_before: int = int(world.get_object_counts().get("pc", 0))
	var npc_count_before: int = int(world.get_object_counts().get("npc", 0))
	_assert_equal(pc_count_before, 1, "default PC exists")
	_assert_equal(npc_count_before, 0, "default map does not seed an NPC")

	var target_cell := {"row": 10, "column": 20}
	world.cycle_brush_next()
	var npc: Variant = world.paint_current_brush(target_cell)
	_assert_equal(ObjectUtilScript.value(npc, "archetype_id", ""), "npc", "painting NPC uses NPC archetype")
	_assert_equal(world.get_cell_occupants(target_cell).size(), 1, "npc occupies target cell")

	world.cycle_brush_previous()
	var pc: Variant = world.paint_current_brush(target_cell)
	_assert_equal(ObjectUtilScript.value(pc, "archetype_id", ""), "pc", "painting PC uses PC archetype")
	_assert_equal(world.get_cell_occupants(target_cell).size(), 2, "pc and npc can share a hex")
	_assert_equal(world.get_object_counts().get("pc", 0), 1, "PC remains unique")

	var new_pc_cell := {"row": 11, "column": 21}
	world.paint_current_brush(new_pc_cell)
	_assert_equal(world.get_cell_occupants(target_cell).size(), 1, "PC moved out of old cell")
	_assert_equal(world.get_cell_occupants(new_pc_cell).size(), 1, "PC moved into new cell")


func _test_world_movement_blocking() -> void:
	var world := GameWorldStateScript.new()
	world.clear_objects()
	var pc = _paint_archetype(world, "pc", {"row": 1, "column": 1})
	var wall = _paint_archetype(world, "wall_long", {"row": 1, "column": 2})
	_paint_archetype(world, "obstacle", {"row": 1, "column": 3})

	_assert_equal(world.can_move_object(str(ObjectUtilScript.value(pc, "id", ""))), true, "PC can move")
	_assert_equal(world.can_move_object(str(ObjectUtilScript.value(wall, "id", ""))), false, "wall cannot move")
	_assert_equal(world.is_cell_blocked({"row": 1, "column": 1}), false, "PC cell does not block movement")
	_assert_equal(world.is_cell_blocked({"row": 1, "column": 2}), true, "wall cell blocks movement")
	_assert_equal(world.is_cell_blocked({"row": 1, "column": 3}), true, "obstacle cell blocks movement")
	_assert_equal(world.get_blocking_occupants({"row": 1, "column": 2}).size(), 1, "blocking occupants include wall")
	_assert_equal(
		world.is_cell_blocked({"row": 1, "column": 2}, str(ObjectUtilScript.value(wall, "id", ""))),
		false,
		"ignored blocking object does not block its own cell"
	)


func _test_paint_rotation_state() -> void:
	var world = _make_default_world()
	_assert_equal(world.get_paint_rotation_step(), 0, "paint rotation starts at zero")

	world.rotate_paint_counterclockwise()
	_assert_equal(world.get_paint_rotation_step(), 5, "counterclockwise paint rotation wraps backward")
	world.rotate_paint_clockwise()
	_assert_equal(world.get_paint_rotation_step(), 0, "clockwise paint rotation returns to zero")

	world.set_paint_rotation_step(2)
	var brush: Variant = world.get_active_brush()
	_assert_equal(ObjectUtilScript.value(brush, "rotation_step", -1), 2, "active brush exposes paint rotation")
	_assert_float_equal(world.get_paint_yaw_degrees(brush), 120.0, 0.0001, "paint yaw uses rotation step")

	var pc_cell := {"row": 4, "column": 5}
	var pc: Variant = world.paint_current_brush(pc_cell)
	_assert_equal(ObjectUtilScript.value(pc, "rotation_step", -1), 2, "painting unique PC updates rotation")

	world.cycle_brush_next()
	_assert_equal(ObjectUtilScript.value(world.get_active_brush(), "rotation_step", -1), 2, "brush cycling keeps paint rotation")
	var npc_cell := {"row": 6, "column": 7}
	var npc: Variant = world.paint_current_brush(npc_cell)
	_assert_equal(ObjectUtilScript.value(npc, "rotation_step", -1), 2, "painting NPC stores rotation")

	world.cycle_brush_next()
	var wall_cell := {"row": 8, "column": 9}
	var wall: Variant = world.paint_current_brush(wall_cell)
	_assert_equal(ObjectUtilScript.value(wall, "archetype_id", ""), "wall_long", "painting after NPC selects long wall")
	_assert_equal(ObjectUtilScript.value(wall, "rotation_step", -1), 2, "painting wall stores rotation")
	_assert_equal(str(wall.summary_text()).contains("("), false, "wall summary omits gender text")


func _test_world_object_rotation_state() -> void:
	var world = _make_default_world()
	var pc = world.get_cell_occupants(GameWorldStateScript.DEFAULT_PC_CELL)[0]
	var pc_id := str(ObjectUtilScript.value(pc, "id", ""))
	_assert_equal(world.get_object(pc_id), pc, "world can look up object by id")

	world.rotate_object(pc_id, 5)
	_assert_equal(ObjectUtilScript.value(pc, "rotation_step", -1), 5, "object rotation wraps backward-equivalent delta")
	world.rotate_object_clockwise(pc_id)
	_assert_equal(ObjectUtilScript.value(pc, "rotation_step", -1), 0, "object clockwise rotation wraps to zero")

	var missing = world.rotate_object_clockwise("missing_object")
	_assert_equal(missing, null, "unknown object rotation is ignored")


func _test_map_codec_round_trip() -> void:
	var world = _make_default_world()
	var npc_cell := {"row": 12, "column": 34}
	world.set_paint_rotation_step(2)
	world.cycle_brush_next()
	var npc: Variant = world.paint_current_brush(npc_cell)

	var text := MapCodecScript.encode_world_text(
		world,
		HexGridMathScript.DEFAULT_ROWS,
		HexGridMathScript.DEFAULT_COLUMNS,
		HexGridMathScript.DEFAULT_SIDE_LENGTH
	)
	var loaded_world := GameWorldStateScript.new()
	var result := MapCodecScript.load_text_into_world(
		text,
		loaded_world,
		HexGridMathScript.DEFAULT_ROWS,
		HexGridMathScript.DEFAULT_COLUMNS,
		HexGridMathScript.DEFAULT_SIDE_LENGTH
	)

	_assert_true(bool(result.get("ok", false)), "encoded map should load")
	_assert_equal(loaded_world.get_object_counts().get("pc", 0), 1, "round trip keeps PC")
	_assert_equal(loaded_world.get_object_counts().get("npc", 0), 1, "round trip keeps NPC")
	_assert_equal(loaded_world.get_cell_occupants(npc_cell).size(), 1, "round trip keeps NPC cell")
	_assert_true(text.contains("\"rotation_step\": 2"), "round trip text encodes object rotation")

	var loaded_npc: Variant = loaded_world.get_cell_occupants(npc_cell)[0]
	_assert_equal(ObjectUtilScript.value(npc, "rotation_step", -1), 2, "source NPC has rotation")
	_assert_equal(ObjectUtilScript.value(loaded_npc, "rotation_step", -1), 2, "round trip keeps NPC rotation")


func _test_map_codec_defaults_missing_rotation() -> void:
	var cell := {"row": 12, "column": 34}
	var text := _map_text([
		_object_payload("npc_1", "npc", cell, 1),
	])
	var loaded_world := GameWorldStateScript.new()
	var result := MapCodecScript.load_text_into_world(
		text,
		loaded_world,
		HexGridMathScript.DEFAULT_ROWS,
		HexGridMathScript.DEFAULT_COLUMNS,
		HexGridMathScript.DEFAULT_SIDE_LENGTH
	)

	_assert_true(bool(result.get("ok", false)), "map missing rotation_step should load")
	var loaded_npc: Variant = loaded_world.get_cell_occupants(cell)[0]
	_assert_equal(ObjectUtilScript.value(loaded_npc, "rotation_step", -1), 0, "missing rotation_step defaults to zero")


func _test_map_validation_failures_keep_world_unchanged() -> void:
	var world = _make_default_world()
	var bad_cases := [
		{
			"label": "invalid JSON",
			"text": "{",
		},
		{
			"label": "unknown archetype",
			"text": _map_text([
				_object_payload("rock_1", "rock", {"row": 1, "column": 1}, 1),
			]),
		},
		{
			"label": "duplicate unique object",
			"text": _map_text([
				_object_payload("pc_1", "pc", {"row": 50, "column": 75}, 1),
				_object_payload("pc_2", "pc", {"row": 51, "column": 75}, 1),
			]),
		},
		{
			"label": "out of bounds object",
			"text": _map_text([
				_object_payload("npc_1", "npc", {"row": 999, "column": 1}, 1),
			]),
		},
		{
			"label": "non-integer rotation",
			"text": _map_text([
				_object_payload("npc_1", "npc", {"row": 1, "column": 1}, 1, "left"),
			]),
		},
		{
			"label": "out of range rotation",
			"text": _map_text([
				_object_payload("npc_1", "npc", {"row": 1, "column": 1}, 1, 6),
			]),
		},
	]

	for bad_case in bad_cases:
		var result := MapCodecScript.load_text_into_world(
			str(bad_case["text"]),
			world,
			HexGridMathScript.DEFAULT_ROWS,
			HexGridMathScript.DEFAULT_COLUMNS,
			HexGridMathScript.DEFAULT_SIDE_LENGTH
		)
		_assert_equal(result.get("ok", true), false, "%s should fail validation" % bad_case["label"])
		_assert_equal(world.get_object_count(), 1, "%s should not replace current world" % bad_case["label"])
		_assert_equal(world.get_object_counts().get("pc", 0), 1, "%s should keep PC" % bad_case["label"])
		_assert_equal(world.get_object_counts().get("npc", 0), 0, "%s should not add NPCs" % bad_case["label"])


func _test_user_map_save_and_load() -> void:
	var world = _make_default_world()
	var npc_cell := {"row": 3, "column": 4}
	world.set_paint_rotation_step(3)
	world.cycle_brush_next()
	world.paint_current_brush(npc_cell)

	var save_result := MapFileStoreScript.save_user_map(
		"codex_test_roundtrip",
		world,
		HexGridMathScript.DEFAULT_ROWS,
		HexGridMathScript.DEFAULT_COLUMNS,
		HexGridMathScript.DEFAULT_SIDE_LENGTH
	)
	_assert_true(bool(save_result.get("ok", false)), "user map save should succeed")
	_assert_true(str(save_result.get("path", "")).begins_with("user://maps/"), "user map save should target user://maps")
	_assert_true(FileAccess.file_exists(str(save_result.get("path", ""))), "user map file should exist")

	var loaded_world := GameWorldStateScript.new()
	var load_result := MapFileStoreScript.load_user_map_into_world(
		"codex_test_roundtrip.ashmap.json",
		loaded_world,
		HexGridMathScript.DEFAULT_ROWS,
		HexGridMathScript.DEFAULT_COLUMNS,
		HexGridMathScript.DEFAULT_SIDE_LENGTH
	)
	_assert_true(bool(load_result.get("ok", false)), "user map load should succeed")
	_assert_equal(loaded_world.get_object_counts().get("pc", 0), 1, "loaded user map keeps PC")
	_assert_equal(loaded_world.get_object_counts().get("npc", 0), 1, "loaded user map keeps NPC")
	_assert_equal(loaded_world.get_cell_occupants(npc_cell).size(), 1, "loaded user map keeps NPC cell")
	_assert_equal(ObjectUtilScript.value(loaded_world.get_cell_occupants(npc_cell)[0], "rotation_step", -1), 3, "loaded user map keeps NPC rotation")

	var reset_result := MapFileStoreScript.load_default_into_world(
		loaded_world,
		HexGridMathScript.DEFAULT_ROWS,
		HexGridMathScript.DEFAULT_COLUMNS,
		HexGridMathScript.DEFAULT_SIDE_LENGTH
	)
	_assert_true(bool(reset_result.get("ok", false)), "default map reload should succeed")
	_assert_equal(loaded_world.get_object_counts().get("pc", 0), 1, "default reload keeps one PC")
	_assert_equal(loaded_world.get_object_counts().get("npc", 0), 0, "default reload clears NPCs")


func _test_painted_object_view_applies_rotation() -> void:
	var catalog := GameObjectArchetypeCatalogScript.new()
	var record: Variant = catalog.create_record(
		"wall_short_1",
		"wall_short",
		{"row": 1, "column": 2},
		1,
		1
	)
	var view := PaintedObjectViewScript.new()
	view.configure(record)

	_assert_float_equal(view.rotation_degrees.y, 150.0, 0.0001, "painted object view applies base yaw and rotation step")
	var rendered := _find_named_child(view, "RenderedObject") as MeshInstance3D
	_assert_true(rendered != null, "painted object view includes rendered object mesh")
	if rendered != null:
		_assert_vector3_approx((rendered.mesh as BoxMesh).size, Vector3(0.5, 8.0, HexGridMathScript.SQRT3), 0.0001, "painted object uses render size")
		_assert_color_approx((rendered.material_override as StandardMaterial3D).albedo_color, Color(0.64, 0.48, 0.30), 0.0001, "painted object uses visual color")

	var pick_area := _find_named_child(view, "ObjectPickArea") as Area3D
	_assert_true(pick_area != null, "painted object view includes pick area")
	if pick_area != null:
		_assert_equal(pick_area.get_meta(InteractionConstantsScript.OBJECT_ID_META), "wall_short_1", "pick area stores object id")
		_assert_equal(pick_area.collision_layer, InteractionConstantsScript.OBJECT_PICK_LAYER, "pick area uses object pick layer")

	var pick_shape := _find_named_child(view, "ObjectPickShape") as CollisionShape3D
	_assert_true(pick_shape != null, "painted object view includes pick shape")
	if pick_shape != null:
		_assert_vector3_approx((pick_shape.shape as BoxShape3D).size, Vector3(0.5, 8.0, HexGridMathScript.SQRT3), 0.0001, "pick shape uses interaction bounds")

	var missing_catalog := GameObjectArchetypeCatalogScript.new()
	missing_catalog.add_archetype("broken", "Broken", false, "", "not_real")
	var broken_record: Variant = missing_catalog.create_record("broken_1", "broken", {"row": 1, "column": 2}, 1)
	var broken_view := PaintedObjectViewScript.new()
	broken_view.configure(broken_record)
	var broken_rendered := _find_named_child(broken_view, "RenderedObject") as MeshInstance3D
	_assert_vector3_approx((broken_rendered.mesh as BoxMesh).size, Vector3.ONE, 0.0001, "missing visual renders as 1x1x1")
	_assert_color_approx((broken_rendered.material_override as StandardMaterial3D).albedo_color, Color(1.0, 0.0, 0.0), 0.0001, "missing visual renders red")
	broken_view.free()
	view.free()


func _test_paint_preview_locked_rotation_and_arrow() -> void:
	var brush: Variant = _make_brush("wall_long", "Long Wall", false, 30.0)
	brush.rotation_step = 2

	var preview := PaintPreviewViewScript.new()
	preview.set_preview(brush, Vector3(1.0, 2.0, 3.0))

	_assert_vector3_approx(preview.position, Vector3(1.0, 2.0, 3.0), 0.0001, "preview locks to supplied position")
	_assert_float_equal(preview.rotation_degrees.y, 150.0, 0.0001, "preview locks to brush yaw")
	_assert_true(_visible_preview_arrow_count(preview) == 2, "preview shows shaft and cone arrow")
	var preview_object := _find_named_child(preview, "PreviewObject") as MeshInstance3D
	_assert_true(preview_object != null and preview_object.visible, "preview renders translucent object")
	if preview_object != null:
		_assert_vector3_approx((preview_object.mesh as BoxMesh).size, Vector3(0.5, 8.0, 2.0), 0.0001, "preview object uses render size")
		var material := preview_object.material_override as StandardMaterial3D
		_assert_float_equal(material.albedo_color.a, 0.5, 0.0001, "preview object is 50 percent translucent")
		_assert_equal(material.transparency, BaseMaterial3D.TRANSPARENCY_ALPHA, "preview object uses alpha transparency")

	_assert_true(_visible_yellow_preview_outline_count(preview) == 12, "preview renders yellow bounds outline")

	preview.hide_preview()
	_assert_true(_visible_preview_arrow_count(preview) == 0, "preview hide hides arrow")
	_assert_true(preview_object == null or not preview_object.visible, "preview hide hides object mesh")
	preview.free()


func _test_object_interaction_controller_candidates() -> void:
	var controller := ObjectInteractionControllerScript.new()
	var nearest: Dictionary = controller.resolve_pick_candidates([
		{"object_id": "npc_2", "distance": 4.0},
		{"object_id": "pc_1", "distance": 2.0},
	], Vector2(10.0, 12.0), false)
	_assert_true(bool(nearest.get("ok", false)), "interaction controller resolves candidates")
	_assert_equal(nearest.get("object_id"), "pc_1", "nearest object wins")

	var tied: Dictionary = controller.resolve_pick_candidates([
		{"object_id": "wall_2", "distance": 3.002},
		{"object_id": "wall_1", "distance": 3.001},
	], Vector2(30.0, 40.0), false)
	_assert_equal(tied.get("object_id"), "wall_1", "tied distance uses deterministic object id ordering")
	_assert_true(controller.get_last_contention_warning().contains("Object pick contention"), "contention stores warning text")
	_assert_true(controller.get_last_contention_warning().contains("wall_1"), "contention warning includes selected id")

	var none: Dictionary = controller.resolve_pick_candidates([
		{"object_id": "", "distance": 1.0},
	], Vector2.ZERO, false)
	_assert_equal(none.get("ok"), false, "invalid candidates are ignored")


func _test_object_action_menu() -> void:
	var catalog := GameObjectArchetypeCatalogScript.new()
	var record: Variant = catalog.create_record("npc_1", "npc", {"row": 1, "column": 2}, 1)
	var menu := ObjectActionMenuScript.new()
	var captured_rotate := {"object_id": ""}
	var captured_move := {"object_id": ""}
	menu.rotate_requested.connect(Callable(self, "_capture_object_id").bind(captured_rotate))
	menu.move_requested.connect(Callable(self, "_capture_object_id").bind(captured_move))
	menu.open_for_object(record, Vector2(1000.0, 800.0), Vector2(320.0, 240.0))

	_assert_equal(menu.get_selected_object_id(), "npc_1", "object action menu stores selected id")
	_assert_equal(menu.get_title_text(), "NPC 1", "object action menu uses display name")
	_assert_true(menu.get_menu_position().x <= 320.0, "object action menu clamps x")
	_assert_true(menu.get_menu_position().y <= 240.0, "object action menu clamps y")

	var rotate_button := _find_button_with_text(menu, "Rotate")
	_assert_true(rotate_button != null, "object action menu includes rotate button")
	if rotate_button != null:
		rotate_button.emit_signal("pressed")
		_assert_equal(captured_rotate.get("object_id"), "npc_1", "rotate button emits selected id")
		_assert_true(menu.is_queued_for_deletion(), "rotate action closes menu")
	menu.free()

	var move_menu := ObjectActionMenuScript.new()
	move_menu.move_requested.connect(Callable(self, "_capture_object_id").bind(captured_move))
	move_menu.open_for_object(record, Vector2(20.0, 20.0), Vector2(320.0, 240.0))
	var move_button := _find_button_with_text(move_menu, "Move")
	_assert_true(move_button != null and move_button.visible, "movable object action menu includes move button")
	if move_button != null:
		move_button.emit_signal("pressed")
		_assert_equal(captured_move.get("object_id"), "npc_1", "move button emits selected id")
		_assert_true(move_menu.is_queued_for_deletion(), "move action closes menu")
	move_menu.free()

	var wall_record: Variant = catalog.create_record("wall_long_1", "wall_long", {"row": 1, "column": 3}, 1)
	var wall_menu := ObjectActionMenuScript.new()
	wall_menu.open_for_object(wall_record, Vector2(20.0, 20.0), Vector2(320.0, 240.0))
	var wall_move_button := _find_button_with_text(wall_menu, "Move")
	_assert_true(wall_move_button != null and not wall_move_button.visible, "non-movable object hides move button")
	wall_menu.free()


func _test_object_movement_controller() -> void:
	var rows := 10
	var columns := 10
	var side_length := HexGridMathScript.DEFAULT_SIDE_LENGTH
	var grid_center := HexGridMathScript.grid_center_offset(rows, columns, side_length)
	var controller := ObjectMovementControllerScript.new()
	controller.configure_grid(rows, columns, side_length, grid_center)
	var path := [
		{"row": 2, "column": 2},
		{"row": 2, "column": 3},
	]
	var started: bool = controller.start("pc_1", path, 6.0, 4.4)
	_assert_equal(started, true, "movement controller starts valid movement")
	_assert_equal(controller.is_active(), true, "movement controller is active after start")

	var start_position := HexGridMathScript.centered_cell_center(2, 2, rows, columns, side_length, grid_center) + Vector3(0.0, 3.0, 0.0)
	var first_update: Dictionary = controller.update(0.1)
	_assert_equal(first_update.get("completed"), false, "movement controller does not complete early")
	_assert_float_equal(controller.get_current_position().distance_to(start_position), 0.44, 0.0001, "movement advances by speed times delta")

	var final_update: Dictionary = controller.update(10.0)
	_assert_equal(final_update.get("completed"), true, "movement controller completes path")
	_assert_equal(controller.is_active(), false, "movement controller deactivates after completion")
	_assert_cell_equal(final_update.get("destination_cell", {}), 2, 3, "movement completion reports destination")


func _test_interaction_prompt_overlay() -> void:
	var prompt := InteractionPromptOverlayScript.new()
	_assert_equal(prompt.is_prompt_visible(), false, "prompt overlay starts hidden")
	prompt.show_prompt("Select a destination")
	_assert_equal(prompt.is_prompt_visible(), true, "prompt overlay can show")
	_assert_equal(prompt.get_prompt_text(), "Select a destination", "prompt overlay stores text")
	prompt.hide_prompt()
	_assert_equal(prompt.is_prompt_visible(), false, "prompt overlay can hide")
	prompt.free()


func _test_overlay_formatter() -> void:
	var brush: Variant = _make_brush("pc", "PC", true)
	var camera_text := DebugOverlayFormatterScript.format_camera_panel(
		Vector3(1.0, 2.0, 3.0),
		Vector3(4.0, 5.0, 6.0),
		15.0,
		45.0,
		90.0
	)
	var paint_mode_text := DebugOverlayFormatterScript.format_mode_panel(
		GameModeControllerScript.MODE_PAINT,
		"Paint",
		2,
		3,
		{},
		[],
		brush,
		0,
		5,
		2,
		120.0
	)
	var inspector_mode_text := DebugOverlayFormatterScript.format_mode_panel(
		GameModeControllerScript.MODE_HEX_INSPECTOR,
		"Hex Tile Inspector",
		0,
		3,
		{"row": 7, "column": 9},
		[],
		brush,
		0,
		5
	)
	var interact_mode_text := DebugOverlayFormatterScript.format_mode_panel(
		GameModeControllerScript.MODE_INTERACT,
		"Interact",
		1,
		3,
		{},
		[],
		brush,
		0,
		5,
		0,
		0.0,
		{"selected_object_id": "npc_1", "selected_object_name": "NPC 1"}
	)
	var world_text := DebugOverlayFormatterScript.format_world_panel(
		"",
		3,
		{"pc": 1, "npc": 2}
	)
	var controls_text := DebugOverlayFormatterScript.format_controls_panel()

	_assert_true(camera_text.contains("Camera"), "camera panel should mention camera")
	_assert_true(camera_text.contains("pitch: 45.00 deg"), "camera panel should include pitch")
	_assert_true(paint_mode_text.contains("current: Paint"), "mode panel should mention paint mode")
	_assert_true(paint_mode_text.contains("brush: PC"), "paint mode panel should mention active brush")
	_assert_true(paint_mode_text.contains("brush slot: 1/5"), "paint mode panel should include brush slot")
	_assert_true(paint_mode_text.contains("rotation: step 2/5 (120 deg)"), "paint mode panel should include paint rotation")
	_assert_true(inspector_mode_text.contains("cell focus: row=7 col=9"), "inspector mode panel should include coords")
	_assert_true(interact_mode_text.contains("selected: NPC 1"), "interact mode panel should include selection")
	_assert_true(world_text.contains("map: default"), "world panel should show default map")
	_assert_true(world_text.contains("objects: 3"), "world panel should show object count")
	_assert_true(controls_text.find("\n") != -1, "controls should be multiline")
	_assert_true(controls_text.contains("' cycle"), "controls should mention mode cycle")
	_assert_true(controls_text.contains("LMB object menu"), "controls should mention interact menu")
	_assert_true(controls_text.contains("Move"), "controls should mention move action")
	_assert_true(controls_text.contains("Ctrl+M map"), "controls should mention map menu")
	_assert_true(controls_text.contains("U/O rotate"), "controls should mention paint rotation")


func _test_debug_overlay_windows() -> void:
	var overlay := DebugOverlayScript.new()

	_assert_equal(overlay.is_overlay_visible(), false, "debug overlay starts hidden")
	_assert_equal(overlay.is_window_visible(DebugOverlayScript.WINDOW_CAMERA), false, "camera window starts hidden")

	overlay.set_camera_text("Camera\npos")
	overlay.set_mode_text("Mode\ncurrent: Hex Tile Inspector")
	overlay.set_world_text("World\nobjects: 1")
	overlay.set_controls_text("Controls")

	_assert_true(
		overlay.get_window_text(DebugOverlayScript.WINDOW_CAMERA).contains("Camera"),
		"camera window text should update while hidden"
	)

	overlay.set_overlay_visible(true)
	_assert_equal(overlay.is_overlay_visible(), true, "debug overlay can be shown")
	overlay.toggle_window(DebugOverlayScript.WINDOW_CAMERA)
	_assert_equal(overlay.is_window_visible(DebugOverlayScript.WINDOW_CAMERA), true, "camera window toggles on")

	overlay.set_overlay_visible(false)
	_assert_equal(overlay.is_overlay_visible(), false, "debug overlay can be hidden")
	_assert_equal(
		overlay.is_window_visible(DebugOverlayScript.WINDOW_CAMERA),
		true,
		"camera window selection persists while overlay is hidden"
	)

	overlay.free()


func _test_main_scene_loads() -> void:
	var packed := load("res://scenes/main.tscn")
	_assert_true(packed is PackedScene, "main scene should load as PackedScene")
	var instance := (packed as PackedScene).instantiate()
	_assert_true(instance != null, "main scene should instantiate")
	if instance != null:
		instance.free()


func _make_brush(archetype_id: String, label: String, unique: bool, base_yaw_degrees: float = 0.0):
	var catalog := GameObjectArchetypeCatalogScript.new()
	var brush = catalog.create_brush(archetype_id)
	if brush == null:
		var missing: Dictionary = ObjectVisualLibraryScript.new().get_spec(ObjectVisualLibraryScript.VISUAL_MISSING)
		brush = PaintBrushScript.create(
			archetype_id,
			label,
			unique,
			"male",
			str(missing.get("visual_id", "")),
			str(missing.get("render_kind", "")),
			missing.get("render_size", Vector3.ONE),
			missing.get("preview_bounds_size", Vector3.ONE),
			missing.get("interaction_bounds_size", Vector3.ONE),
			missing.get("color", Color.WHITE),
			base_yaw_degrees
		)
	brush.label = label
	brush.unique = unique
	brush.base_yaw_degrees = base_yaw_degrees
	return brush


func _make_default_world():
	var world := GameWorldStateScript.new()
	var result := MapFileStoreScript.load_default_into_world(
		world,
		HexGridMathScript.DEFAULT_ROWS,
		HexGridMathScript.DEFAULT_COLUMNS,
		HexGridMathScript.DEFAULT_SIDE_LENGTH
	)
	_assert_true(bool(result.get("ok", false)), "default map should load: %s" % str(result.get("error", "")))
	return world


func _paint_archetype(world, archetype_id: String, cell: Dictionary):
	var object_id := "%s_test_%d" % [archetype_id, world.get_object_count() + 1]
	var record = world.get_object_catalog().create_record(
		object_id,
		archetype_id,
		cell,
		world.get_object_count() + 1
	)
	var objects: Array = world.get_objects()
	objects.append(record)
	world.replace_objects(objects, world.get_object_count() + 2)
	return record


func _map_text(objects: Array) -> String:
	return JSON.stringify({
		"schema_version": MapCodecScript.SCHEMA_VERSION,
		"grid": {
			"rows": HexGridMathScript.DEFAULT_ROWS,
			"columns": HexGridMathScript.DEFAULT_COLUMNS,
			"side_length": HexGridMathScript.DEFAULT_SIDE_LENGTH,
		},
		"objects": objects,
	})


func _object_payload(
	object_id: String,
	archetype_id: String,
	cell: Dictionary,
	instance_index: int,
	rotation_step = null
) -> Dictionary:
	var payload := {
		"id": object_id,
		"archetype_id": archetype_id,
		"cell": cell,
		"instance_index": instance_index,
	}
	if rotation_step != null:
		payload["rotation_step"] = rotation_step

	return payload


func _visible_preview_arrow_count(preview: Node) -> int:
	var count := 0
	for child in preview.get_children():
		if not (child is MeshInstance3D):
			continue

		var mesh_child := child as MeshInstance3D
		if mesh_child.visible and (mesh_child.name == "PreviewArrowShaft" or mesh_child.name == "PreviewArrowHead"):
			count += 1

	return count


func _visible_yellow_preview_outline_count(preview: Node) -> int:
	var count := 0
	for child in preview.get_children():
		if not (child is MeshInstance3D):
			continue

		var mesh_child := child as MeshInstance3D
		if not mesh_child.visible:
			continue
		var material := mesh_child.material_override as StandardMaterial3D
		if material != null and material.albedo_color == Color.YELLOW:
			count += 1

	return count


func _find_named_child(root: Node, child_name: String) -> Node:
	if root.name == child_name:
		return root

	for child in root.get_children():
		var found := _find_named_child(child, child_name)
		if found != null:
			return found

	return null


func _find_button_with_text(root: Node, text: String) -> Button:
	if root is Button and (root as Button).text == text:
		return root as Button

	for child in root.get_children():
		var found := _find_button_with_text(child, text)
		if found != null:
			return found

	return null


func _cell_array_has(cells: Array, expected: Dictionary) -> bool:
	for cell in cells:
		if cell is Dictionary and _cells_equal(cell as Dictionary, expected):
			return true

	return false


func _path_has_cell(path: Array, expected: Dictionary) -> bool:
	return _cell_array_has(path, expected)


func _cells_equal(a: Dictionary, b: Dictionary) -> bool:
	if a.is_empty() or b.is_empty():
		return false

	return int(a.get("row", -1)) == int(b.get("row", -2)) and int(a.get("column", -1)) == int(b.get("column", -2))


func _capture_object_id(object_id: String, capture: Dictionary) -> void:
	capture["object_id"] = object_id


func _assert_cell_equal(cell: Dictionary, row: int, column: int, label: String) -> void:
	if cell.is_empty() or int(cell.get("row", -1)) != row or int(cell.get("column", -1)) != column:
		_failures += 1
		push_error("%s: expected row=%d col=%d, got %s" % [label, row, column, cell])


func _assert_true(condition: bool, label: String) -> void:
	if not condition:
		_failures += 1
		push_error("%s" % label)


func _assert_equal(actual: Variant, expected: Variant, label: String) -> void:
	if actual != expected:
		_failures += 1
		push_error("%s: expected %s, got %s" % [label, expected, actual])


func _assert_float_equal(actual: float, expected: float, tolerance: float, label: String) -> void:
	if not is_equal_approx(actual, expected):
		if absf(actual - expected) > tolerance:
			_failures += 1
			push_error("%s: expected %.4f, got %.4f" % [label, expected, actual])


func _assert_vector3_approx(actual: Vector3, expected: Vector3, tolerance: float, label: String) -> void:
	if actual.distance_to(expected) > tolerance:
		_failures += 1
		push_error("%s: expected %s, got %s" % [label, expected, actual])


func _assert_color_approx(actual: Color, expected: Color, tolerance: float, label: String) -> void:
	if (
		absf(actual.r - expected.r) > tolerance
		or absf(actual.g - expected.g) > tolerance
		or absf(actual.b - expected.b) > tolerance
		or absf(actual.a - expected.a) > tolerance
	):
		_failures += 1
		push_error("%s: expected %s, got %s" % [label, expected, actual])
