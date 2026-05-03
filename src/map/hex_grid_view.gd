class_name HexGridView
extends Node3D

@export var rows := HexGridMath.DEFAULT_ROWS
@export var columns := HexGridMath.DEFAULT_COLUMNS
@export var side_length := HexGridMath.DEFAULT_SIDE_LENGTH
@export var stroke_width := HexGridMath.DEFAULT_STROKE_WIDTH

var grid_center := Vector3.ZERO

var _base_mesh: MeshInstance3D
var _has_rebuilt := false


func _ready() -> void:
	_ensure_nodes()
	if not _has_rebuilt:
		rebuild()


func rebuild() -> void:
	_ensure_nodes()
	grid_center = HexGridMath.grid_center_offset(rows, columns, side_length)
	_base_mesh.mesh = _build_mesh_for_grid(stroke_width, Color.BLACK, grid_center)
	_has_rebuilt = true


func pick_cell_at_local_position(local_position: Vector3) -> Dictionary:
	return HexGridMath.world_to_cell(local_position, rows, columns, side_length, grid_center)


func get_cell_world_position(cell: Dictionary) -> Vector3:
	if cell.is_empty():
		return Vector3.ZERO

	return HexGridMath.centered_cell_center(
		int(cell.get("row", 0)),
		int(cell.get("column", 0)),
		rows,
		columns,
		side_length,
		grid_center
	)


func get_cell_focus_payload(cell: Dictionary, highlighted: bool) -> Dictionary:
	if cell.is_empty():
		return {}

	return HexGridMath.cell_focus_payload(
		int(cell["row"]),
		int(cell["column"]),
		rows,
		columns,
		side_length,
		grid_center,
		highlighted
	)


func _ensure_nodes() -> void:
	if _base_mesh == null:
		_base_mesh = MeshInstance3D.new()
		_base_mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(_base_mesh)


func _build_mesh_for_grid(thickness: float, color: Color, offset: Vector3) -> Mesh:
	return _build_mesh_for_cells(_all_cells(), thickness, color, offset)


func _build_mesh_for_cell(cell: Dictionary, thickness: float, color: Color, offset: Vector3) -> Mesh:
	return _build_mesh_for_cells([cell], thickness, color, offset)


func _build_mesh_for_cells(cells: Array, thickness: float, color: Color, offset: Vector3) -> Mesh:
	var surface_tool := SurfaceTool.new()
	surface_tool.begin(Mesh.PRIMITIVE_TRIANGLES)

	for cell in cells:
		var row := int(cell["row"])
		var column := int(cell["column"])
		var corners := HexGridMath.centered_cell_corners(row, column, rows, columns, side_length, offset)
		_add_hex_outline(surface_tool, corners, thickness)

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


func _add_hex_outline(surface_tool: SurfaceTool, corners: PackedVector3Array, thickness: float) -> void:
	for index in range(6):
		var start := corners[index]
		var end := corners[(index + 1) % 6]
		_add_edge_quad(surface_tool, start, end, thickness)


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


func _all_cells() -> Array:
	var cells: Array = []

	for row in range(rows):
		for column in range(columns):
			cells.append({
				"row": row,
				"column": column,
			})

	return cells
