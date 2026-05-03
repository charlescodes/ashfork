class_name ObjectMovementController
extends RefCounted

const HexGridMathScript := preload("res://src/map/hex_grid_math.gd")

var rows := HexGridMath.DEFAULT_ROWS
var columns := HexGridMath.DEFAULT_COLUMNS
var side_length := HexGridMath.DEFAULT_SIDE_LENGTH
var grid_center := Vector3.ZERO

var _active := false
var _object_id := ""
var _path_cells: Array = []
var _path_points: Array[Vector3] = []
var _speed_feet_per_second := 0.0
var _segment_index := 0
var _current_position := Vector3.ZERO


func configure_grid(rows_value: int, columns_value: int, side_length_value: float, grid_center_value: Vector3) -> void:
	rows = rows_value
	columns = columns_value
	side_length = side_length_value
	grid_center = grid_center_value


func start(object_id: String, path_cells: Array, object_height: float, speed_feet_per_second: float) -> bool:
	cancel()
	if object_id.strip_edges() == "" or path_cells.size() < 2 or speed_feet_per_second <= 0.0:
		return false

	_object_id = object_id
	_path_cells = _duplicate_cells(path_cells)
	_speed_feet_per_second = speed_feet_per_second
	_path_points = []
	for cell in _path_cells:
		_path_points.append(_cell_world_position(cell, object_height))

	_segment_index = 0
	_current_position = _path_points[0]
	_active = true
	return true


func cancel() -> void:
	_active = false
	_object_id = ""
	_path_cells = []
	_path_points = []
	_speed_feet_per_second = 0.0
	_segment_index = 0
	_current_position = Vector3.ZERO


func update(delta: float) -> Dictionary:
	if not _active:
		return {
			"active": false,
			"completed": false,
		}

	var completed := false
	var remaining_distance := maxf(delta, 0.0) * _speed_feet_per_second
	while remaining_distance > 0.0 and _active:
		var next_index := _segment_index + 1
		if next_index >= _path_points.size():
			completed = true
			_active = false
			break

		var next_position := _path_points[next_index]
		var segment_distance := _current_position.distance_to(next_position)
		if segment_distance <= 0.0001:
			_current_position = next_position
			_segment_index += 1
			continue

		if remaining_distance >= segment_distance:
			_current_position = next_position
			remaining_distance -= segment_distance
			_segment_index += 1
			if _segment_index >= _path_points.size() - 1:
				completed = true
				_active = false
				break
			continue

		_current_position += (_current_position.direction_to(next_position) * remaining_distance)
		remaining_distance = 0.0

	return {
		"active": _active,
		"completed": completed,
		"object_id": _object_id,
		"position": _current_position,
		"destination_cell": get_destination_cell(),
	}


func is_active() -> bool:
	return _active


func get_object_id() -> String:
	return _object_id


func get_current_position() -> Vector3:
	return _current_position


func get_destination_cell() -> Dictionary:
	if _path_cells.is_empty():
		return {}

	return (_path_cells[_path_cells.size() - 1] as Dictionary).duplicate(true)


func _cell_world_position(cell: Dictionary, object_height: float) -> Vector3:
	var center := HexGridMathScript.centered_cell_center(
		int(cell.get("row", 0)),
		int(cell.get("column", 0)),
		rows,
		columns,
		side_length,
		grid_center
	)
	return center + Vector3(0.0, object_height * 0.5, 0.0)


func _duplicate_cells(cells: Array) -> Array:
	var duplicates: Array = []
	for cell in cells:
		if cell is Dictionary:
			duplicates.append((cell as Dictionary).duplicate(true))
	return duplicates
