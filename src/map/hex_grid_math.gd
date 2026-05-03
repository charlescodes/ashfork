class_name HexGridMath
extends RefCounted

const SQRT3 := 1.7320508075688772

const DEFAULT_ROWS := 100
const DEFAULT_COLUMNS := 150
const DEFAULT_SIDE_LENGTH := 1.0
const DEFAULT_STROKE_WIDTH := 1.0 / 12.0
const DEFAULT_FOCUS_STROKE_WIDTH := 2.0 / 12.0
const DEFAULT_SURFACE_LIFT := 0.01

const HEX_KIND := "hex_tile"
const HEX_LABEL := "Hex tile"


static func raw_cell_center(row: int, column: int, side_length: float) -> Vector3:
	var x := side_length * SQRT3 * (float(column) + 0.5 * float(row & 1))
	var z := side_length * 1.5 * float(row)
	return Vector3(x, 0.0, z)


static func raw_cell_corners(row: int, column: int, side_length: float) -> PackedVector3Array:
	return cell_corners(raw_cell_center(row, column, side_length), side_length)


static func cell_corners(center: Vector3, side_length: float) -> PackedVector3Array:
	var points := PackedVector3Array()
	points.resize(6)

	for index in range(6):
		var angle := deg_to_rad(60.0 * float(index) - 30.0)
		points[index] = Vector3(
			center.x + side_length * cos(angle),
			center.y,
			center.z + side_length * sin(angle)
		)

	return points


static func grid_center_offset(rows: int, columns: int, side_length: float) -> Vector3:
	var min_x := INF
	var max_x := -INF
	var min_z := INF
	var max_z := -INF

	for row in range(rows):
		for column in range(columns):
			var corners := raw_cell_corners(row, column, side_length)
			for point in corners:
				min_x = min(min_x, point.x)
				max_x = max(max_x, point.x)
				min_z = min(min_z, point.z)
				max_z = max(max_z, point.z)

	return Vector3((min_x + max_x) * 0.5, 0.0, (min_z + max_z) * 0.5)


static func centered_cell_center(
	row: int,
	column: int,
	rows: int,
	columns: int,
	side_length: float,
	grid_center: Vector3
) -> Vector3:
	return raw_cell_center(row, column, side_length) - grid_center


static func centered_cell_corners(
	row: int,
	column: int,
	rows: int,
	columns: int,
	side_length: float,
	grid_center: Vector3
) -> PackedVector3Array:
	return cell_corners(centered_cell_center(row, column, rows, columns, side_length, grid_center), side_length)


static func world_to_cell(
	world_position: Vector3,
	rows: int,
	columns: int,
	side_length: float,
	grid_center: Vector3
) -> Dictionary:
	var adjusted := world_position + grid_center
	var x := adjusted.x / side_length
	var z := adjusted.z / side_length

	var q := SQRT3 / 3.0 * x - 1.0 / 3.0 * z
	var r := 2.0 / 3.0 * z

	var cube := _cube_round(q, -q - r, r)
	var row := cube.z
	var column := cube.x + int((float(row) - float(row & 1)) / 2.0)

	var cell := {
		"row": row,
		"column": column,
	}

	if not is_cell_in_bounds(cell, rows, columns):
		return {}

	return cell


static func is_cell_in_bounds(cell: Dictionary, rows: int, columns: int) -> bool:
	if not cell.has("row") or not cell.has("column"):
		return false

	var row := int(cell["row"])
	var column := int(cell["column"])
	return row >= 0 and row < rows and column >= 0 and column < columns


static func neighbor_cells(cell: Dictionary, rows: int, columns: int) -> Array:
	if cell.is_empty():
		return []

	var row := int(cell.get("row", -1))
	var column := int(cell.get("column", -1))
	var offsets := [
		Vector2i(0, -1),
		Vector2i(0, 1),
	]
	if row & 1 == 0:
		offsets.append_array([
			Vector2i(-1, -1),
			Vector2i(-1, 0),
			Vector2i(1, -1),
			Vector2i(1, 0),
		])
	else:
		offsets.append_array([
			Vector2i(-1, 0),
			Vector2i(-1, 1),
			Vector2i(1, 0),
			Vector2i(1, 1),
		])

	var neighbors: Array = []
	for offset in offsets:
		var neighbor := {
			"row": row + offset.x,
			"column": column + offset.y,
		}
		if is_cell_in_bounds(neighbor, rows, columns):
			neighbors.append(neighbor)

	return neighbors


static func cell_distance(a: Dictionary, b: Dictionary) -> int:
	if a.is_empty() or b.is_empty():
		return 0

	var cube_a := _offset_to_cube(a)
	var cube_b := _offset_to_cube(b)
	return maxi(
		absi(cube_a.x - cube_b.x),
		maxi(absi(cube_a.y - cube_b.y), absi(cube_a.z - cube_b.z))
	)


static func cell_focus_payload(
	row: int,
	column: int,
	rows: int,
	columns: int,
	side_length: float,
	grid_center: Vector3,
	highlighted: bool
) -> Dictionary:
	return {
		"kind": HEX_KIND,
		"label": HEX_LABEL,
		"row": row,
		"column": column,
		"highlighted": highlighted,
		"center": centered_cell_center(row, column, rows, columns, side_length, grid_center),
	}


static func _offset_to_cube(cell: Dictionary) -> Vector3i:
	var row := int(cell.get("row", 0))
	var column := int(cell.get("column", 0))
	var x := column - int((float(row) - float(row & 1)) / 2.0)
	var z := row
	var y := -x - z
	return Vector3i(x, y, z)


static func _cube_round(x: float, y: float, z: float) -> Vector3i:
	var rx := roundi(x)
	var ry := roundi(y)
	var rz := roundi(z)

	var x_diff := absf(float(rx) - x)
	var y_diff := absf(float(ry) - y)
	var z_diff := absf(float(rz) - z)

	if x_diff > y_diff and x_diff > z_diff:
		rx = -ry - rz
	elif y_diff > z_diff:
		ry = -rx - rz
	else:
		rz = -rx - ry

	return Vector3i(rx, ry, rz)
