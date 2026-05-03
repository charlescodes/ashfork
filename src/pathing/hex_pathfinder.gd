class_name HexPathfinder
extends RefCounted

const HexGridMathScript := preload("res://src/map/hex_grid_math.gd")


static func find_path(
	start_cell: Dictionary,
	destination_cell: Dictionary,
	world_state,
	ignored_object_id: String = "",
	rows: int = HexGridMath.DEFAULT_ROWS,
	columns: int = HexGridMath.DEFAULT_COLUMNS
) -> Array:
	if start_cell.is_empty() or destination_cell.is_empty():
		return []
	if not HexGridMathScript.is_cell_in_bounds(start_cell, rows, columns):
		return []
	if not HexGridMathScript.is_cell_in_bounds(destination_cell, rows, columns):
		return []

	var start := _normalized_cell(start_cell)
	var destination := _normalized_cell(destination_cell)
	var start_key := _cell_key(start)
	var destination_key := _cell_key(destination)

	if start_key == destination_key:
		return [start]
	if world_state != null and world_state.is_cell_blocked(destination, ignored_object_id):
		return []

	var open_keys: Array[String] = [start_key]
	var open_lookup := {start_key: true}
	var came_from: Dictionary = {}
	var g_score := {start_key: 0}
	var cells_by_key := {
		start_key: start,
		destination_key: destination,
	}

	while not open_keys.is_empty():
		var current_key := _lowest_score_key(open_keys, g_score, cells_by_key, destination)
		if current_key == destination_key:
			return _reconstruct_path(came_from, cells_by_key, current_key)

		open_keys.erase(current_key)
		open_lookup.erase(current_key)
		var current_cell: Dictionary = cells_by_key[current_key]
		var current_score := int(g_score.get(current_key, 0))

		for neighbor in HexGridMathScript.neighbor_cells(current_cell, rows, columns):
			var neighbor_key := _cell_key(neighbor)
			if world_state != null and world_state.is_cell_blocked(neighbor, ignored_object_id):
				continue

			var tentative_score := current_score + 1
			if g_score.has(neighbor_key) and tentative_score >= int(g_score[neighbor_key]):
				continue

			came_from[neighbor_key] = current_key
			g_score[neighbor_key] = tentative_score
			cells_by_key[neighbor_key] = _normalized_cell(neighbor)
			if not open_lookup.has(neighbor_key):
				open_keys.append(neighbor_key)
				open_lookup[neighbor_key] = true

	return []


static func _lowest_score_key(open_keys: Array[String], g_score: Dictionary, cells_by_key: Dictionary, destination: Dictionary) -> String:
	var best_key := ""
	var best_score := INF
	var best_distance := INF
	for key in open_keys:
		var cell: Dictionary = cells_by_key[key]
		var distance := HexGridMathScript.cell_distance(cell, destination)
		var score := float(g_score.get(key, 0)) + float(distance)
		if score < best_score or (is_equal_approx(score, best_score) and distance < best_distance):
			best_key = key
			best_score = score
			best_distance = distance

	return best_key


static func _reconstruct_path(came_from: Dictionary, cells_by_key: Dictionary, current_key: String) -> Array:
	var keys: PackedStringArray = [current_key]
	while came_from.has(current_key):
		current_key = str(came_from[current_key])
		keys.insert(0, current_key)

	var path: Array = []
	for key in keys:
		path.append((cells_by_key[key] as Dictionary).duplicate(true))

	return path


static func _normalized_cell(cell: Dictionary) -> Dictionary:
	return {
		"row": int(cell.get("row", -1)),
		"column": int(cell.get("column", -1)),
	}


static func _cell_key(cell: Dictionary) -> String:
	return "%d:%d" % [int(cell.get("row", -1)), int(cell.get("column", -1))]
