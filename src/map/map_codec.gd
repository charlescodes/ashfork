class_name MapCodec
extends RefCounted

const HexGridMathScript := preload("res://src/map/hex_grid_math.gd")
const ObjectUtilScript := preload("res://src/objects/object_util.gd")

const SCHEMA_VERSION := 1
const MAP_EXTENSION := ".ashmap.json"
const ROTATION_STEP_COUNT := 6


static func encode_world(
	world_state,
	rows: int,
	columns: int,
	side_length: float
) -> Dictionary:
	var objects: Array = []
	for object in world_state.get_objects():
		var cell: Dictionary = ObjectUtilScript.value(object, "current_cell", {})
		objects.append({
			"id": str(ObjectUtilScript.value(object, "id", "")),
			"archetype_id": str(ObjectUtilScript.value(object, "archetype_id", "")),
			"cell": {
				"row": int(cell.get("row", -1)),
				"column": int(cell.get("column", -1)),
			},
			"instance_index": int(ObjectUtilScript.value(object, "instance_index", 1)),
			"rotation_step": int(ObjectUtilScript.value(object, "rotation_step", 0)),
		})

	return {
		"schema_version": SCHEMA_VERSION,
		"grid": {
			"rows": rows,
			"columns": columns,
			"side_length": side_length,
		},
		"objects": objects,
	}


static func encode_world_text(
	world_state,
	rows: int,
	columns: int,
	side_length: float
) -> String:
	return JSON.stringify(encode_world(world_state, rows, columns, side_length), "\t")


static func load_text_into_world(
	text: String,
	world_state,
	rows: int,
	columns: int,
	side_length: float
) -> Dictionary:
	var decoded := decode_text(
		text,
		world_state.get_object_catalog(),
		rows,
		columns,
		side_length
	)
	if not bool(decoded.get("ok", false)):
		return decoded

	world_state.replace_objects(
		decoded.get("records", []),
		int(decoded.get("next_id", 1))
	)
	return _ok({
		"object_count": world_state.get_object_count(),
	})


static func decode_text(
	text: String,
	archetype_catalog,
	rows: int,
	columns: int,
	side_length: float
) -> Dictionary:
	var parser := JSON.new()
	var parse_error := parser.parse(text)
	if parse_error != OK:
		return _fail("Invalid JSON: %s" % parser.get_error_message())

	return decode_map_data(
		parser.data,
		archetype_catalog,
		rows,
		columns,
		side_length
	)


static func decode_map_data(
	data,
	archetype_catalog,
	rows: int,
	columns: int,
	side_length: float
) -> Dictionary:
	if not (data is Dictionary):
		return _fail("Map root must be an object.")

	var map_data: Dictionary = data
	if not _is_integer_value(map_data.get("schema_version", null)):
		return _fail("Map schema_version must be an integer.")
	if int(map_data.get("schema_version", -1)) != SCHEMA_VERSION:
		return _fail("Unsupported map schema version.")

	var grid = map_data.get("grid", null)
	if not (grid is Dictionary):
		return _fail("Map grid metadata is missing.")

	var grid_result := _validate_grid(grid as Dictionary, rows, columns, side_length)
	if not bool(grid_result.get("ok", false)):
		return grid_result

	var objects = map_data.get("objects", null)
	if not (objects is Array):
		return _fail("Map objects must be an array.")

	var records: Array = []
	var used_ids: Dictionary = {}
	var unique_archetype_ids: Dictionary = {}
	var next_id := 1

	for object_index in range((objects as Array).size()):
		var object = (objects as Array)[object_index]
		var object_result := _decode_object(
			object,
			object_index,
			archetype_catalog,
			rows,
			columns,
			used_ids,
			unique_archetype_ids
		)
		if not bool(object_result.get("ok", false)):
			return object_result

		var record = object_result.get("record", null)
		records.append(record)
		next_id = max(next_id, int(object_result.get("next_id", 1)))

	return _ok({
		"records": records,
		"next_id": next_id,
	})


static func _validate_grid(
	grid: Dictionary,
	rows: int,
	columns: int,
	side_length: float
) -> Dictionary:
	if not _is_integer_value(grid.get("rows", null)):
		return _fail("Map grid rows must be an integer.")
	if not _is_integer_value(grid.get("columns", null)):
		return _fail("Map grid columns must be an integer.")
	if not _is_number_value(grid.get("side_length", null)):
		return _fail("Map grid side_length must be a number.")

	if int(grid["rows"]) != rows or int(grid["columns"]) != columns:
		return _fail("Map grid dimensions do not match this build.")

	if absf(float(grid["side_length"]) - side_length) > 0.0001:
		return _fail("Map grid side_length does not match this build.")

	return _ok()


static func _decode_object(
	object,
	object_index: int,
	archetype_catalog,
	rows: int,
	columns: int,
	used_ids: Dictionary,
	unique_archetype_ids: Dictionary
) -> Dictionary:
	if not (object is Dictionary):
		return _fail("Map object %d must be an object." % object_index)

	var object_data: Dictionary = object
	var object_id := str(object_data.get("id", "")).strip_edges()
	if object_id == "":
		return _fail("Map object %d is missing an id." % object_index)
	if used_ids.has(object_id):
		return _fail("Map object id '%s' is duplicated." % object_id)

	var archetype_id := str(object_data.get("archetype_id", "")).strip_edges()
	if archetype_id == "":
		return _fail("Map object '%s' is missing an archetype_id." % object_id)
	if archetype_catalog == null or not archetype_catalog.has_archetype(archetype_id):
		return _fail("Map object '%s' uses unknown archetype '%s'." % [object_id, archetype_id])

	var cell = object_data.get("cell", null)
	if not (cell is Dictionary):
		return _fail("Map object '%s' is missing a cell." % object_id)

	var cell_result := _decode_cell(cell as Dictionary, rows, columns, object_id)
	if not bool(cell_result.get("ok", false)):
		return cell_result

	if not _is_integer_value(object_data.get("instance_index", null)):
		return _fail("Map object '%s' is missing an integer instance_index." % object_id)

	var instance_index := int(object_data["instance_index"])
	if instance_index < 1:
		return _fail("Map object '%s' instance_index must be positive." % object_id)

	var rotation_result := _decode_rotation_step(object_data, object_id)
	if not bool(rotation_result.get("ok", false)):
		return rotation_result

	var archetype: Dictionary = archetype_catalog.get_archetype(archetype_id)
	if bool(archetype.get("unique", false)):
		if unique_archetype_ids.has(archetype_id):
			return _fail("Map has multiple unique '%s' objects." % archetype_id)
		unique_archetype_ids[archetype_id] = object_id

	var record = archetype_catalog.create_record(
		object_id,
		archetype_id,
		cell_result.get("cell", {}),
		instance_index,
		int(rotation_result.get("rotation_step", 0))
	)
	if record == null:
		return _fail("Map object '%s' could not be created." % object_id)

	used_ids[object_id] = true
	return _ok({
		"record": record,
		"next_id": _next_id_after(object_id),
	})


static func _decode_cell(
	cell: Dictionary,
	rows: int,
	columns: int,
	object_id: String
) -> Dictionary:
	if not _is_integer_value(cell.get("row", null)) or not _is_integer_value(cell.get("column", null)):
		return _fail("Map object '%s' cell row/column must be integers." % object_id)

	var decoded_cell := {
		"row": int(cell["row"]),
		"column": int(cell["column"]),
	}
	if not HexGridMathScript.is_cell_in_bounds(decoded_cell, rows, columns):
		return _fail("Map object '%s' cell is out of bounds." % object_id)

	return _ok({
		"cell": decoded_cell,
	})


static func _decode_rotation_step(object_data: Dictionary, object_id: String) -> Dictionary:
	if not object_data.has("rotation_step"):
		return _ok({
			"rotation_step": 0,
		})

	if not _is_integer_value(object_data.get("rotation_step", null)):
		return _fail("Map object '%s' rotation_step must be an integer." % object_id)

	var rotation_step := int(object_data["rotation_step"])
	if rotation_step < 0 or rotation_step >= ROTATION_STEP_COUNT:
		return _fail("Map object '%s' rotation_step must be from 0 to 5." % object_id)

	return _ok({
		"rotation_step": rotation_step,
	})


static func _next_id_after(object_id: String) -> int:
	var separator_index := object_id.rfind("_")
	if separator_index < 0 or separator_index >= object_id.length() - 1:
		return 1

	var suffix := object_id.substr(separator_index + 1)
	if not suffix.is_valid_int():
		return 1

	return int(suffix) + 1


static func _is_integer_value(value) -> bool:
	var value_type := typeof(value)
	if value_type == TYPE_INT:
		return true
	if value_type == TYPE_FLOAT:
		return is_equal_approx(float(value), float(roundi(float(value))))
	return false


static func _is_number_value(value) -> bool:
	var value_type := typeof(value)
	return value_type == TYPE_INT or value_type == TYPE_FLOAT


static func _ok(extra: Dictionary = {}) -> Dictionary:
	var result := {"ok": true}
	for key in extra.keys():
		result[key] = extra[key]
	return result


static func _fail(message: String) -> Dictionary:
	return {
		"ok": false,
		"error": message,
	}
