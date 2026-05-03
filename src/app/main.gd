extends Node3D

const CameraRigScript := preload("res://src/camera/camera_rig.gd")
const CameraStateScript := preload("res://src/camera/camera_state.gd")
const DebugOverlayFormatterScript := preload("res://src/debug/debug_overlay_formatter.gd")
const DebugOverlayScript := preload("res://src/debug/debug_overlay.gd")
const GameModeControllerScript := preload("res://src/modes/game_mode_controller.gd")
const GameWorldStateScript := preload("res://src/objects/game_world_state.gd")
const HexInteractionOverlayScript := preload("res://src/interaction/hex_interaction_overlay.gd")
const HexGridMath := preload("res://src/map/hex_grid_math.gd")
const HexGridViewScript := preload("res://src/map/hex_grid_view.gd")
const MapFileStoreScript := preload("res://src/map/map_file_store.gd")
const MapMenuScript := preload("res://src/map/map_menu.gd")
const ObjectActionMenuScript := preload("res://src/interaction/object_action_menu.gd")
const ObjectInteractionControllerScript := preload("res://src/interaction/object_interaction_controller.gd")
const ObjectUtilScript := preload("res://src/objects/object_util.gd")
const PaintPreviewViewScript := preload("res://src/paint/paint_preview_view.gd")
const WorldObjectLayerScript := preload("res://src/objects/world_object_layer.gd")

const ANGLE_STEP_DEGREES := 1.0
const HEIGHT_STEP_FEET := 1.0
const PREVIEW_PAN_SCALE := 0.5
const PREVIEW_PAN_SCALE_SLOW := 0.25

var _camera_rig
var _debug_overlay
var _game_world
var _hex_grid
var _hex_overlay
var _interaction_controller
var _map_menu
var _mode_controller
var _object_action_menu
var _object_layer
var _preview_view
var _world_environment: WorldEnvironment
var _dir_light: DirectionalLight3D
var _focused_cell: Dictionary = {}
var _current_map_name := ""
var _dragging_right := false


func _ready() -> void:
	_mode_controller = GameModeControllerScript.new()
	_game_world = GameWorldStateScript.new()
	_create_world()
	_create_hex_grid()
	_create_hex_overlay()
	_load_default_map()
	_create_camera()
	_create_interaction_controller()
	_create_object_layer()
	_create_preview()
	_create_overlay()
	_create_map_menu()
	_sync_world_objects()
	_update_focused_cell()
	_update_overlay()


func _process(_delta: float) -> void:
	if _is_map_menu_visible():
		_update_overlay()
		return

	_update_focused_cell()
	_update_preview()
	_update_overlay()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if (event as InputEventKey).keycode == KEY_ESCAPE:
			_handle_escape()
			return

		if _handle_map_menu_key(event as InputEventKey):
			return

		if _is_map_menu_visible():
			return

		_handle_key(event as InputEventKey)
		return

	if _is_map_menu_visible():
		return

	if event is InputEventMouseButton:
		var mouse_button := event as InputEventMouseButton
		if mouse_button.button_index == MOUSE_BUTTON_RIGHT:
			_dragging_right = mouse_button.pressed
			return

		if mouse_button.button_index == MOUSE_BUTTON_LEFT and mouse_button.pressed and mouse_button.ctrl_pressed:
			_commit_paint()
			return

		if mouse_button.button_index == MOUSE_BUTTON_LEFT and mouse_button.pressed and _is_interact_mode():
			_handle_interact_click(mouse_button.position)
			return

	if event is InputEventMouseMotion and _dragging_right:
		var motion := event as InputEventMouseMotion
		var pan_scale := PREVIEW_PAN_SCALE_SLOW if motion.shift_pressed else PREVIEW_PAN_SCALE
		_camera_rig.pan(motion.relative, pan_scale)


func _create_world() -> void:
	_world_environment = WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.90, 0.88, 0.84)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(1.0, 1.0, 1.0)
	environment.ambient_light_energy = 1.0
	_world_environment.environment = environment
	add_child(_world_environment)

	_dir_light = DirectionalLight3D.new()
	_dir_light.rotation_degrees = Vector3(-55.0, 40.0, 0.0)
	_dir_light.light_energy = 2.0
	add_child(_dir_light)


func _create_hex_grid() -> void:
	_hex_grid = HexGridViewScript.new()
	_hex_grid.rows = HexGridMath.DEFAULT_ROWS
	_hex_grid.columns = HexGridMath.DEFAULT_COLUMNS
	_hex_grid.side_length = HexGridMath.DEFAULT_SIDE_LENGTH
	_hex_grid.stroke_width = HexGridMath.DEFAULT_STROKE_WIDTH
	add_child(_hex_grid)
	_hex_grid.rebuild()


func _create_hex_overlay() -> void:
	_hex_overlay = HexInteractionOverlayScript.new()
	add_child(_hex_overlay)
	_hex_overlay.configure_grid(
		_hex_grid.rows,
		_hex_grid.columns,
		_hex_grid.side_length,
		_hex_grid.grid_center
	)


func _create_camera() -> void:
	_camera_rig = CameraRigScript.new()
	add_child(_camera_rig)
	_camera_rig.position = Vector3.ZERO


func _create_interaction_controller() -> void:
	_interaction_controller = ObjectInteractionControllerScript.new()


func _create_object_layer() -> void:
	_object_layer = WorldObjectLayerScript.new()
	add_child(_object_layer)
	_object_layer.configure_grid(
		_hex_grid.rows,
		_hex_grid.columns,
		_hex_grid.side_length,
		_hex_grid.grid_center
	)


func _create_preview() -> void:
	_preview_view = PaintPreviewViewScript.new()
	add_child(_preview_view)
	_preview_view.hide_preview()


func _create_overlay() -> void:
	_debug_overlay = DebugOverlayScript.new()
	add_child(_debug_overlay)


func _create_map_menu() -> void:
	_map_menu = MapMenuScript.new()
	add_child(_map_menu)
	_map_menu.save_requested.connect(Callable(self, "_on_map_menu_save_requested"))
	_map_menu.load_requested.connect(Callable(self, "_on_map_menu_load_requested"))
	_map_menu.new_requested.connect(Callable(self, "_on_map_menu_new_requested"))
	_map_menu.close_requested.connect(Callable(self, "_close_map_menu"))


func _handle_key(event: InputEventKey) -> void:
	match event.keycode:
		KEY_APOSTROPHE:
			_cycle_mode()
		KEY_SEMICOLON:
			_debug_overlay.set_overlay_visible(not _debug_overlay.is_overlay_visible())
		KEY_COMMA:
			if _is_paint_mode():
				_game_world.cycle_brush_previous()
		KEY_PERIOD:
			if _is_paint_mode():
				_game_world.cycle_brush_next()
		KEY_U:
			if _is_paint_mode():
				_game_world.rotate_paint_counterclockwise()
		KEY_O:
			if _is_paint_mode():
				_game_world.rotate_paint_clockwise()
		KEY_MINUS, KEY_KP_SUBTRACT:
			_camera_rig.nudge_pitch(-ANGLE_STEP_DEGREES)
		KEY_EQUAL, KEY_KP_ADD:
			_camera_rig.nudge_pitch(ANGLE_STEP_DEGREES)
		KEY_BRACKETLEFT:
			_camera_rig.nudge_height(HEIGHT_STEP_FEET)
		KEY_BRACKETRIGHT:
			_camera_rig.nudge_height(-HEIGHT_STEP_FEET)


func _handle_map_menu_key(event: InputEventKey) -> bool:
	if event.keycode == KEY_M and event.ctrl_pressed:
		_toggle_map_menu()
		return true

	return false


func _handle_escape() -> void:
	if _is_map_menu_visible():
		_close_map_menu()
		return

	if _is_object_action_menu_visible():
		_close_object_action_menu()
		return

	get_tree().quit()


func _commit_paint() -> void:
	if not _is_paint_mode() or _focused_cell.is_empty():
		return

	_game_world.paint_current_brush(_focused_cell)
	_sync_world_objects()


func _sync_world_objects() -> void:
	if _object_layer == null:
		return

	_object_layer.sync_from_state(_game_world)
	if _interaction_controller != null and _interaction_controller.has_selection():
		if _game_world.get_object(_interaction_controller.get_selected_object_id()) == null:
			_close_object_action_menu()


func _load_default_map() -> Dictionary:
	var result := MapFileStoreScript.load_default_into_world(
		_game_world,
		_hex_grid.rows,
		_hex_grid.columns,
		_hex_grid.side_length
	)
	if not bool(result.get("ok", false)):
		push_error("Default map failed to load: %s" % str(result.get("error", "unknown error")))
		return result

	_current_map_name = ""
	return result


func _on_map_menu_save_requested(map_name: String) -> void:
	var result := MapFileStoreScript.save_user_map(
		map_name,
		_game_world,
		_hex_grid.rows,
		_hex_grid.columns,
		_hex_grid.side_length
	)
	if not bool(result.get("ok", false)):
		_map_menu.set_status(str(result.get("error", "Save failed.")), true)
		return

	_current_map_name = str(result.get("map_name", ""))
	_map_menu.set_map_name(_current_map_name)
	_map_menu.set_status("Saved %s." % str(result.get("path", "")))


func _on_map_menu_load_requested(map_name: String) -> void:
	_close_object_action_menu()
	var result := MapFileStoreScript.load_user_map_into_world(
		map_name,
		_game_world,
		_hex_grid.rows,
		_hex_grid.columns,
		_hex_grid.side_length
	)
	if not bool(result.get("ok", false)):
		_map_menu.set_status(str(result.get("error", "Load failed.")), true)
		return

	_current_map_name = str(result.get("map_name", ""))
	_map_menu.set_map_name(_current_map_name)
	_map_menu.set_status("Loaded %s." % str(result.get("path", "")))
	_sync_world_objects()


func _on_map_menu_new_requested() -> void:
	_close_object_action_menu()
	var result := _load_default_map()
	if not bool(result.get("ok", false)):
		_map_menu.set_status(str(result.get("error", "Default map load failed.")), true)
		return

	_current_map_name = ""
	_map_menu.set_map_name("")
	_map_menu.set_status("Loaded the default map. Enter a filename to save a copy.")
	_sync_world_objects()


func _toggle_map_menu() -> void:
	if _is_map_menu_visible():
		_close_map_menu()
		return

	_open_map_menu()


func _open_map_menu() -> void:
	_dragging_right = false
	_close_object_action_menu()
	_clear_focused_cell()
	if _preview_view != null:
		_preview_view.hide_preview()

	_map_menu.set_map_name(_current_map_name)
	_map_menu.open_menu()


func _close_map_menu() -> void:
	if _map_menu == null:
		return

	_map_menu.close_menu()


func _is_map_menu_visible() -> bool:
	return _map_menu != null and _map_menu.is_menu_visible()


func _handle_interact_click(cursor_position: Vector2) -> void:
	if _interaction_controller == null or _camera_rig == null:
		_close_object_action_menu()
		return

	var camera: Camera3D = _camera_rig.get_camera()
	var pick_result: Dictionary = _interaction_controller.pick_object(camera, cursor_position, _game_world)
	if not bool(pick_result.get("ok", false)):
		_close_object_action_menu()
		return

	var object_id := str(pick_result.get("object_id", ""))
	var object = _game_world.get_object(object_id) if _game_world != null else null
	if object == null:
		_close_object_action_menu()
		return

	_open_object_action_menu(object, cursor_position)


func _open_object_action_menu(object, cursor_position: Vector2) -> void:
	_close_object_action_menu(false)
	_object_action_menu = ObjectActionMenuScript.new()
	add_child(_object_action_menu)
	_object_action_menu.rotate_requested.connect(Callable(self, "_on_object_menu_rotate_requested"))
	_object_action_menu.tree_exited.connect(Callable(self, "_on_object_action_menu_tree_exited").bind(_object_action_menu))
	_object_action_menu.open_for_object(object, cursor_position, get_viewport().get_visible_rect().size)


func _close_object_action_menu(clear_selection: bool = true) -> void:
	var menu = _object_action_menu
	_object_action_menu = null
	if menu != null and is_instance_valid(menu):
		menu.queue_free()
	if clear_selection and _interaction_controller != null:
		_interaction_controller.clear_selection()


func _on_object_menu_rotate_requested(object_id: String) -> void:
	if _game_world == null:
		return

	var rotated_object = _game_world.rotate_object_clockwise(object_id)
	if rotated_object != null:
		_sync_world_objects()


func _on_object_action_menu_tree_exited(menu) -> void:
	if _object_action_menu == menu:
		_object_action_menu = null
		if _interaction_controller != null:
			_interaction_controller.clear_selection()


func _is_object_action_menu_visible() -> bool:
	return _object_action_menu != null and is_instance_valid(_object_action_menu)


func _update_focused_cell() -> void:
	if _camera_rig == null or _hex_grid == null:
		_clear_focused_cell()
		return

	var camera: Camera3D = _camera_rig.get_camera()
	if camera == null:
		_clear_focused_cell()
		return

	var mouse_position: Vector2 = get_viewport().get_mouse_position()
	var ray_origin: Vector3 = camera.project_ray_origin(mouse_position)
	var ray_direction: Vector3 = camera.project_ray_normal(mouse_position)

	if absf(ray_direction.y) < 0.0001:
		_clear_focused_cell()
		return

	var distance: float = -ray_origin.y / ray_direction.y
	if distance < 0.0:
		_clear_focused_cell()
		return

	var hit_position: Vector3 = ray_origin + ray_direction * distance
	var local_position: Vector3 = _hex_grid.to_local(hit_position)
	var cell: Dictionary = _hex_grid.pick_cell_at_local_position(local_position)

	if cell.is_empty():
		_clear_focused_cell()
		return

	if _focused_cell != cell:
		_focused_cell = cell
		_sync_focused_cell_overlay()


func _clear_focused_cell() -> void:
	if _focused_cell.is_empty():
		return

	_focused_cell = {}
	_sync_focused_cell_overlay()
	if _preview_view != null:
		_preview_view.hide_preview()


func _sync_focused_cell_overlay() -> void:
	if _hex_overlay == null:
		return

	if _focused_cell.is_empty() or not (_is_hex_inspector_mode() or _is_paint_mode()):
		_hex_overlay.clear_focused_cell()
		return

	_hex_overlay.set_focused_cell(_focused_cell)


func _update_preview() -> void:
	if _preview_view == null:
		return

	if not _is_paint_mode():
		_preview_view.hide_preview()
		return

	var brush: Variant = _game_world.get_active_brush() if _game_world != null else null
	if brush == null or _focused_cell.is_empty():
		_preview_view.hide_preview()
		return

	var render_size: Vector3 = ObjectUtilScript.value(brush, "render_size", Vector3.ONE)
	var preview_position: Vector3 = _hex_grid.get_cell_world_position(_focused_cell)
	_preview_view.set_preview(
		brush,
		preview_position + Vector3(0.0, render_size.y * 0.5 + 0.02, 0.0)
	)


func _update_overlay() -> void:
	if _debug_overlay == null:
		return

	var snapshot: Dictionary = _camera_rig.get_snapshot() if _camera_rig != null else {}
	var camera_position: Vector3 = snapshot.get("camera_position", Vector3.ZERO)
	var rig_position: Vector3 = snapshot.get("rig_position", Vector3.ZERO)
	var height_feet: float = float(snapshot.get("height_feet", CameraStateScript.DEFAULT_HEIGHT_FEET))
	var pitch_degrees: float = float(snapshot.get("pitch_degrees", CameraStateScript.DEFAULT_PITCH_DEGREES))
	var yaw_degrees: float = float(snapshot.get("yaw_degrees", CameraStateScript.DEFAULT_YAW_DEGREES))
	var brush: Variant = _game_world.get_active_brush() if _game_world != null else null
	var brush_index: int = _game_world.get_active_brush_index() if _game_world != null else -1
	var brush_count: int = _game_world.get_brush_count() if _game_world != null else 0
	var paint_rotation_step: int = _game_world.get_paint_rotation_step() if _game_world != null else 0
	var paint_yaw_degrees: float = _game_world.get_paint_yaw_degrees(brush) if _game_world != null else 0.0
	var object_count: int = _game_world.get_object_count() if _game_world != null else 0
	var world_counts: Dictionary = _game_world.get_object_counts() if _game_world != null else {}
	var mode_snapshot: Dictionary = _mode_controller.get_snapshot() if _mode_controller != null else {}
	var mode_id: String = str(mode_snapshot.get("mode_id", GameModeControllerScript.MODE_HEX_INSPECTOR))
	var mode_label: String = str(mode_snapshot.get("label", "Hex Tile Inspector"))
	var mode_index: int = int(mode_snapshot.get("index", 0))
	var mode_count: int = int(mode_snapshot.get("count", 1))

	var focused_occupants: Array = []
	if not _focused_cell.is_empty() and _game_world != null:
		focused_occupants = _game_world.get_cell_occupants(_focused_cell)

	var interaction_snapshot: Dictionary = _interaction_controller.get_debug_snapshot(_game_world) if _interaction_controller != null else {}

	_debug_overlay.set_camera_text(
		DebugOverlayFormatterScript.format_camera_panel(
			camera_position,
			rig_position,
			height_feet,
			pitch_degrees,
			yaw_degrees
		)
	)
	_debug_overlay.set_mode_text(
		DebugOverlayFormatterScript.format_mode_panel(
			mode_id,
			mode_label,
			mode_index,
			mode_count,
			_focused_cell,
			focused_occupants,
			brush,
			brush_index,
			brush_count,
			paint_rotation_step,
			paint_yaw_degrees,
			interaction_snapshot
		)
	)
	_debug_overlay.set_world_text(
		DebugOverlayFormatterScript.format_world_panel(_current_map_name, object_count, world_counts)
	)
	_debug_overlay.set_controls_text(DebugOverlayFormatterScript.format_controls_panel())


func _cycle_mode() -> void:
	if _mode_controller == null:
		return

	_mode_controller.cycle_next()
	_close_object_action_menu()
	_sync_focused_cell_overlay()
	if not _is_paint_mode() and _preview_view != null:
		_preview_view.hide_preview()


func _is_hex_inspector_mode() -> bool:
	return _mode_controller != null and _mode_controller.is_mode(GameModeControllerScript.MODE_HEX_INSPECTOR)


func _is_interact_mode() -> bool:
	return _mode_controller != null and _mode_controller.is_mode(GameModeControllerScript.MODE_INTERACT)


func _is_paint_mode() -> bool:
	return _mode_controller != null and _mode_controller.is_mode(GameModeControllerScript.MODE_PAINT)
