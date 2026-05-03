class_name WorldObjectLayer
extends Node3D

const PaintedObjectViewScript := preload("res://src/objects/painted_object_view.gd")
const HexGridMathScript := preload("res://src/map/hex_grid_math.gd")
const ObjectUtilScript := preload("res://src/objects/object_util.gd")

var rows := HexGridMath.DEFAULT_ROWS
var columns := HexGridMath.DEFAULT_COLUMNS
var side_length := HexGridMath.DEFAULT_SIDE_LENGTH
var grid_center := Vector3.ZERO

var _views_by_id: Dictionary = {}


func sync_from_state(world_state) -> void:
	if world_state == null:
		return

	var live_ids: Dictionary = {}
	for object in world_state.get_objects():
		live_ids[str(ObjectUtilScript.value(object, "id", ""))] = true
		_upsert_object_view(object)

	_cleanup_missing_views(live_ids)


func configure_grid(rows_value: int, columns_value: int, side_length_value: float, grid_center_value: Vector3) -> void:
	rows = rows_value
	columns = columns_value
	side_length = side_length_value
	grid_center = grid_center_value


func set_object_world_position(object_id: String, world_position: Vector3) -> void:
	var view: Node3D = _views_by_id.get(object_id, null)
	if view == null:
		return

	view.call("set_world_position", world_position)


func _upsert_object_view(object) -> void:
	var object_id: String = str(ObjectUtilScript.value(object, "id", ""))
	var view: Node3D = _views_by_id.get(object_id, null)
	if view == null:
		view = PaintedObjectViewScript.new()
		add_child(view)
		_views_by_id[object_id] = view

	view.call("configure", object)
	var object_cell: Dictionary = ObjectUtilScript.value(object, "current_cell", {})
	var cell_center := HexGridMathScript.centered_cell_center(
		int(object_cell.get("row", 0)),
		int(object_cell.get("column", 0)),
		rows,
		columns,
		side_length,
		grid_center
	)
	var object_size: Vector3 = ObjectUtilScript.value(object, "render_size", Vector3.ONE)
	view.call("set_world_position", cell_center + Vector3(0.0, object_size.y * 0.5, 0.0))


func _cleanup_missing_views(live_ids: Dictionary) -> void:
	var removed_ids: Array[String] = []
	for object_id in _views_by_id.keys():
		if not live_ids.has(object_id):
			var view: Node = _views_by_id[object_id]
			if view != null:
				view.queue_free()
			removed_ids.append(object_id)

	for object_id in removed_ids:
		_views_by_id.erase(object_id)
