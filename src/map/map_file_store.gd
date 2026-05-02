class_name MapFileStore
extends RefCounted

const MapCodecScript := preload("res://src/map/map_codec.gd")

const DEFAULT_MAP_PATH := "res://maps/default.ashmap.json"
const USER_MAP_DIR := "user://maps"
const MAP_EXTENSION := MapCodecScript.MAP_EXTENSION


static func load_default_into_world(
	world_state,
	rows: int,
	columns: int,
	side_length: float
) -> Dictionary:
	return load_path_into_world(DEFAULT_MAP_PATH, world_state, rows, columns, side_length)


static func load_user_map_into_world(
	map_name: String,
	world_state,
	rows: int,
	columns: int,
	side_length: float
) -> Dictionary:
	var normalized_name := normalize_map_name(map_name)
	if normalized_name == "":
		return _fail("Enter a map filename.")

	return load_path_into_world(
		user_path_for_name(normalized_name),
		world_state,
		rows,
		columns,
		side_length,
		{"map_name": normalized_name}
	)


static func load_path_into_world(
	path: String,
	world_state,
	rows: int,
	columns: int,
	side_length: float,
	extra: Dictionary = {}
) -> Dictionary:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return _fail("Could not open map '%s'." % path)

	var text := file.get_as_text()
	var result := MapCodecScript.load_text_into_world(text, world_state, rows, columns, side_length)
	if not bool(result.get("ok", false)):
		return result

	result["path"] = path
	for key in extra.keys():
		result[key] = extra[key]
	return result


static func save_user_map(
	map_name: String,
	world_state,
	rows: int,
	columns: int,
	side_length: float
) -> Dictionary:
	var normalized_name := normalize_map_name(map_name)
	if normalized_name == "":
		return _fail("Enter a map filename.")

	var dir_error := DirAccess.make_dir_recursive_absolute(USER_MAP_DIR)
	if dir_error != OK:
		return _fail("Could not create user map folder.")

	var path := user_path_for_name(normalized_name)
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return _fail("Could not save map '%s'." % path)

	file.store_string(MapCodecScript.encode_world_text(world_state, rows, columns, side_length))
	return _ok({
		"map_name": normalized_name,
		"path": path,
	})


static func normalize_map_name(map_name: String) -> String:
	var normalized := map_name.strip_edges().replace("\\", "/").get_file().strip_edges()
	if normalized.ends_with(MAP_EXTENSION):
		normalized = normalized.substr(0, normalized.length() - MAP_EXTENSION.length())
	elif normalized.ends_with(".json"):
		normalized = normalized.substr(0, normalized.length() - ".json".length())
	elif normalized.ends_with(".ashmap"):
		normalized = normalized.substr(0, normalized.length() - ".ashmap".length())

	return normalized.strip_edges()


static func user_path_for_name(map_name: String) -> String:
	var normalized_name := normalize_map_name(map_name)
	if normalized_name == "":
		return ""

	return "%s/%s%s" % [USER_MAP_DIR, normalized_name, MAP_EXTENSION]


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
