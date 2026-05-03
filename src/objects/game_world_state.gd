class_name GameWorldState
extends RefCounted

const GameObjectArchetypeCatalogScript := preload("res://src/objects/game_object_archetype_catalog.gd")
const ObjectUtilScript := preload("res://src/objects/object_util.gd")

const DEFAULT_PC_CELL := {"row": 50, "column": 75}
const ROTATION_STEP_COUNT := 6
const ROTATION_STEP_DEGREES := 60.0

var object_catalog
var brush_palette

var _objects_by_id: Dictionary = {}
var _objects_by_cell: Dictionary = {}
var _ordered_object_ids: Array[String] = []
var _unique_object_ids: Dictionary = {}
var _next_id := 1
var _paint_rotation_step := 0


func _init(archetype_catalog = null) -> void:
	object_catalog = archetype_catalog if archetype_catalog != null else GameObjectArchetypeCatalogScript.new()
	brush_palette = object_catalog.create_brush_palette()


func get_object_catalog():
	return object_catalog


func get_active_brush():
	return _apply_paint_rotation_to_brush(brush_palette.current_brush())


func get_active_brush_index() -> int:
	return brush_palette.current_index()


func get_brush_count() -> int:
	return brush_palette.count()


func cycle_brush_next():
	return _apply_paint_rotation_to_brush(brush_palette.cycle_next())


func cycle_brush_previous():
	return _apply_paint_rotation_to_brush(brush_palette.cycle_previous())


func get_paint_rotation_step() -> int:
	return _paint_rotation_step


func get_paint_yaw_degrees(brush = null) -> float:
	var active_brush = brush if brush != null else get_active_brush()
	var base_yaw := float(ObjectUtilScript.value(active_brush, "base_yaw_degrees", 0.0))
	return base_yaw + float(_paint_rotation_step) * ROTATION_STEP_DEGREES


func set_paint_rotation_step(rotation_step: int) -> int:
	_paint_rotation_step = _normalize_rotation_step(rotation_step)
	_apply_paint_rotation_to_brush(brush_palette.current_brush())
	return _paint_rotation_step


func rotate_paint_counterclockwise() -> int:
	return set_paint_rotation_step(_paint_rotation_step - 1)


func rotate_paint_clockwise() -> int:
	return set_paint_rotation_step(_paint_rotation_step + 1)


func rotate_object(object_id: String, delta_steps: int):
	var object = get_object(object_id)
	if object == null:
		return null

	object.rotation_step = _normalize_rotation_step(int(ObjectUtilScript.value(object, "rotation_step", 0)) + delta_steps)
	return object


func rotate_object_clockwise(object_id: String):
	return rotate_object(object_id, 1)


func get_objects():
	var objects: Array = []
	for object_id in _ordered_object_ids:
		if _objects_by_id.has(object_id):
			objects.append(_objects_by_id[object_id])
	return objects


func get_object(object_id: String):
	return _objects_by_id.get(object_id, null)


func get_object_counts() -> Dictionary:
	var counts := {}
	for object in get_objects():
		var archetype_id: String = str(ObjectUtilScript.value(object, "archetype_id", ""))
		counts[archetype_id] = int(counts.get(archetype_id, 0)) + 1
	return counts


func get_object_count() -> int:
	return _ordered_object_ids.size()


func get_cell_occupants(cell: Dictionary):
	var cell_key := _cell_key(cell)
	var occupants: Array = []
	if not _objects_by_cell.has(cell_key):
		return occupants

	for object_id in _objects_by_cell[cell_key]:
		if _objects_by_id.has(object_id):
			occupants.append(_objects_by_id[object_id])
	return occupants


func can_move_object(object_id: String) -> bool:
	var object = get_object(object_id)
	if object == null:
		return false

	return bool(ObjectUtilScript.value(object, "movable", false))


func get_blocking_occupants(cell: Dictionary, ignored_object_id: String = "") -> Array:
	var blockers: Array = []
	for occupant in get_cell_occupants(cell):
		var object_id := str(ObjectUtilScript.value(occupant, "id", ""))
		if ignored_object_id != "" and object_id == ignored_object_id:
			continue
		if bool(ObjectUtilScript.value(occupant, "blocks_movement", false)):
			blockers.append(occupant)

	return blockers


func is_cell_blocked(cell: Dictionary, ignored_object_id: String = "") -> bool:
	return not get_blocking_occupants(cell, ignored_object_id).is_empty()


func paint_current_brush(cell: Dictionary):
	var brush = get_active_brush()
	if brush == null or cell.is_empty():
		return null

	if bool(ObjectUtilScript.value(brush, "unique", false)):
		var archetype_id: String = str(ObjectUtilScript.value(brush, "archetype_id", ""))
		var unique_id: String = str(_unique_object_ids.get(archetype_id, ""))
		if unique_id != "":
			return move_object(unique_id, cell, _paint_rotation_step)

		return _create_object_from_brush(brush, cell, true)

	return _create_object_from_brush(brush, cell, false)


func move_object(object_id: String, cell: Dictionary, rotation_step: int = -1):
	if not _objects_by_id.has(object_id) or cell.is_empty():
		return null

	var object = _objects_by_id[object_id]
	_remove_object_from_cell(object)
	object.current_cell = cell.duplicate(true)
	if rotation_step >= 0:
		object.rotation_step = _normalize_rotation_step(rotation_step)
	_add_object_to_cell(object)
	return object


func get_cell_focus_summary(cell: Dictionary) -> String:
	if cell.is_empty():
		return "none"

	var occupants: Array = get_cell_occupants(cell)
	if occupants.is_empty():
		return "empty"

	var summaries: PackedStringArray = []
	for occupant in occupants:
		summaries.append(occupant.summary_text())

	return ", ".join(summaries)


func replace_objects(objects: Array, next_id: int = 1) -> void:
	clear_objects()
	for object in objects:
		_register_object(object)

	_next_id = max(1, next_id)


func clear_objects() -> void:
	_objects_by_id.clear()
	_objects_by_cell.clear()
	_ordered_object_ids.clear()
	_unique_object_ids.clear()
	_next_id = 1


func _create_object_from_brush(brush, cell: Dictionary, is_unique: bool):
	var archetype_id: String = str(ObjectUtilScript.value(brush, "archetype_id", ""))
	var object_id: String = _allocate_id(archetype_id)
	var instance_index: int = 1
	if not is_unique:
		instance_index = _next_instance_index_for_archetype(archetype_id)

	var record = object_catalog.create_record(
		object_id,
		archetype_id,
		cell,
		instance_index,
		_paint_rotation_step
	)
	if record == null:
		return null

	_register_object(record)
	if is_unique:
		_unique_object_ids[archetype_id] = str(ObjectUtilScript.value(record, "id", ""))

	return record


func _register_object(object) -> void:
	var object_id := str(ObjectUtilScript.value(object, "id", ""))
	if object_id == "":
		return

	_objects_by_id[object_id] = object
	_ordered_object_ids.append(object_id)
	_add_object_to_cell(object)

	var archetype_id := str(ObjectUtilScript.value(object, "archetype_id", ""))
	if bool(ObjectUtilScript.value(object, "unique", false)):
		_unique_object_ids[archetype_id] = object_id


func _add_object_to_cell(object) -> void:
	var cell_key := _cell_key(ObjectUtilScript.value(object, "current_cell", {}))
	if not _objects_by_cell.has(cell_key):
		_objects_by_cell[cell_key] = []

	var occupant_ids: Array = _objects_by_cell[cell_key]
	var object_id: String = str(ObjectUtilScript.value(object, "id", ""))
	if not occupant_ids.has(object_id):
		occupant_ids.append(object_id)


func _remove_object_from_cell(object) -> void:
	var cell_key := _cell_key(ObjectUtilScript.value(object, "current_cell", {}))
	if not _objects_by_cell.has(cell_key):
		return

	var occupant_ids: Array = _objects_by_cell[cell_key]
	occupant_ids.erase(str(ObjectUtilScript.value(object, "id", "")))
	if occupant_ids.is_empty():
		_objects_by_cell.erase(cell_key)


func _allocate_id(archetype_id: String) -> String:
	var id := "%s_%d" % [archetype_id, _next_id]
	while _objects_by_id.has(id):
		_next_id += 1
		id = "%s_%d" % [archetype_id, _next_id]

	_next_id += 1
	return id


func _next_instance_index_for_archetype(archetype_id: String) -> int:
	var index := 1
	for object in get_objects():
		if str(ObjectUtilScript.value(object, "archetype_id", "")) == archetype_id:
			index = max(index, int(ObjectUtilScript.value(object, "instance_index", 0)) + 1)
	return index


func _apply_paint_rotation_to_brush(brush):
	if brush != null:
		brush.rotation_step = _paint_rotation_step
	return brush


func _normalize_rotation_step(rotation_step: int) -> int:
	return posmod(rotation_step, ROTATION_STEP_COUNT)


func _cell_key(cell: Dictionary) -> String:
	if cell.is_empty():
		return ""

	return "%d:%d" % [int(cell.get("row", -1)), int(cell.get("column", -1))]
