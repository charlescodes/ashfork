class_name HexInteractionOverlay
extends Node3D

const HexGridMathScript := preload("res://src/map/hex_grid_math.gd")

@export var focus_stroke_width := HexGridMath.DEFAULT_FOCUS_STROKE_WIDTH
@export var path_stroke_width := HexGridMath.DEFAULT_STROKE_WIDTH

var rows := HexGridMath.DEFAULT_ROWS
var columns := HexGridMath.DEFAULT_COLUMNS
var side_length := HexGridMath.DEFAULT_SIDE_LENGTH
var grid_center := Vector3.ZERO

var _focus_mesh: MeshInstance3D
var _path_mesh: MeshInstance3D
var _focused_cell := {"row": -1, "column": -1}
var _path_cells: Array = []


func _ready() -> void:
	_ensure_nodes()


func configure_grid(rows_value: int, columns_value: int, side_length_value: float, grid_center_value: Vector3) -> void:
	rows = rows_value
	columns = columns_value
	side_length = side_length_value
	grid_center = grid_center_value
	clear_focused_cell()


func set_focused_cell(cell: Dictionary) -> void:
	_ensure_nodes()
	if cell.is_empty():
		clear_focused_cell()
		return

	if _focused_cell == cell:
		return

	_focused_cell = {
		"row": int(cell["row"]),
		"column": int(cell["column"]),
	}
	_focus_mesh.mesh = _build_mesh_for_cell(_focused_cell, focus_stroke_width, Color.YELLOW, grid_center)


func clear_focused_cell() -> void:
	_ensure_nodes()
	if _focused_cell.is_empty() or int(_focused_cell.get("row", -1)) == -1:
		return

	_focused_cell = {"row": -1, "column": -1}
	_focus_mesh.mesh = null


func set_path_cells(cells: Array) -> void:
	_ensure_nodes()
	_path_cells = _duplicate_cells(cells)
	if _path_cells.size() < 2:
		clear_path()
		return

	_path_mesh.mesh = _build_path_mesh(_path_cells, path_stroke_width, Color.YELLOW, grid_center)


func clear_path() -> void:
	_ensure_nodes()
	_path_cells = []
	_path_mesh.mesh = null


func get_focused_cell() -> Dictionary:
	if _focused_cell.is_empty() or int(_focused_cell.get("row", -1)) == -1:
		return {}

	return _focused_cell.duplicate(true)


func get_path_cells() -> Array:
	return _duplicate_cells(_path_cells)


func _ensure_nodes() -> void:
	if _focus_mesh == null:
		_focus_mesh = MeshInstance3D.new()
		_focus_mesh.name = "FocusedCellMesh"
		_focus_mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(_focus_mesh)

	if _path_mesh == null:
		_path_mesh = MeshInstance3D.new()
		_path_mesh.name = "PathMesh"
		_path_mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(_path_mesh)


func _build_mesh_for_cell(cell: Dictionary, thickness: float, color: Color, offset: Vector3) -> Mesh:
	var surface_tool := SurfaceTool.new()
	surface_tool.begin(Mesh.PRIMITIVE_TRIANGLES)

	var row := int(cell["row"])
	var column := int(cell["column"])
	var corners := HexGridMathScript.centered_cell_corners(row, column, rows, columns, side_length, offset)
	for index in range(6):
		var start := corners[index]
		var end := corners[(index + 1) % 6]
		_add_edge_quad(surface_tool, start, end, thickness)

	var mesh := surface_tool.commit()
	_apply_mesh_material(mesh, color)
	return mesh


func _build_path_mesh(cells: Array, thickness: float, color: Color, offset: Vector3) -> Mesh:
	var surface_tool := SurfaceTool.new()
	surface_tool.begin(Mesh.PRIMITIVE_TRIANGLES)

	for index in range(cells.size() - 1):
		var start_cell: Dictionary = cells[index]
		var end_cell: Dictionary = cells[index + 1]
		var start := HexGridMathScript.centered_cell_center(
			int(start_cell.get("row", 0)),
			int(start_cell.get("column", 0)),
			rows,
			columns,
			side_length,
			offset
		)
		var end := HexGridMathScript.centered_cell_center(
			int(end_cell.get("row", 0)),
			int(end_cell.get("column", 0)),
			rows,
			columns,
			side_length,
			offset
		)
		_add_edge_quad(surface_tool, start, end, thickness)

	var mesh := surface_tool.commit()
	_apply_mesh_material(mesh, color)
	return mesh


func _apply_mesh_material(mesh: Mesh, color: Color) -> void:
	if mesh == null:
		return

	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.transparency = BaseMaterial3D.TRANSPARENCY_DISABLED

	if mesh is ArrayMesh:
		(mesh as ArrayMesh).surface_set_material(0, material)


func _add_edge_quad(surface_tool: SurfaceTool, start: Vector3, end: Vector3, thickness: float) -> void:
	var direction := (end - start).normalized()
	var perpendicular := Vector3(-direction.z, 0.0, direction.x) * (thickness * 0.5)
	var lift := Vector3(0.0, HexGridMath.DEFAULT_SURFACE_LIFT, 0.0)

	var a := start + perpendicular + lift
	var b := start - perpendicular + lift
	var c := end - perpendicular + lift
	var d := end + perpendicular + lift

	surface_tool.add_vertex(a)
	surface_tool.add_vertex(b)
	surface_tool.add_vertex(c)

	surface_tool.add_vertex(a)
	surface_tool.add_vertex(c)
	surface_tool.add_vertex(d)


func _duplicate_cells(cells: Array) -> Array:
	var duplicates: Array = []
	for cell in cells:
		if cell is Dictionary:
			duplicates.append((cell as Dictionary).duplicate(true))
	return duplicates
