class_name OutlineMeshBuilder
extends RefCounted

static func box_edge_specs(size: Vector3, thickness: float) -> Array:
	var half := size * 0.5
	var specs: Array = []

	_add_x_edge_specs(specs, Vector3(-half.x, -half.y, -half.z), Vector3(half.x, -half.y, -half.z), thickness)
	_add_z_edge_specs(specs, Vector3(half.x, -half.y, -half.z), Vector3(half.x, -half.y, half.z), thickness)
	_add_x_edge_specs(specs, Vector3(half.x, -half.y, half.z), Vector3(-half.x, -half.y, half.z), thickness)
	_add_z_edge_specs(specs, Vector3(-half.x, -half.y, half.z), Vector3(-half.x, -half.y, -half.z), thickness)

	_add_x_edge_specs(specs, Vector3(-half.x, half.y, -half.z), Vector3(half.x, half.y, -half.z), thickness)
	_add_z_edge_specs(specs, Vector3(half.x, half.y, -half.z), Vector3(half.x, half.y, half.z), thickness)
	_add_x_edge_specs(specs, Vector3(half.x, half.y, half.z), Vector3(-half.x, half.y, half.z), thickness)
	_add_z_edge_specs(specs, Vector3(-half.x, half.y, half.z), Vector3(-half.x, half.y, -half.z), thickness)

	_add_y_edge_specs(specs, Vector3(-half.x, -half.y, -half.z), Vector3(-half.x, half.y, -half.z), thickness)
	_add_y_edge_specs(specs, Vector3(half.x, -half.y, -half.z), Vector3(half.x, half.y, -half.z), thickness)
	_add_y_edge_specs(specs, Vector3(half.x, -half.y, half.z), Vector3(half.x, half.y, half.z), thickness)
	_add_y_edge_specs(specs, Vector3(-half.x, -half.y, half.z), Vector3(-half.x, half.y, half.z), thickness)

	return specs


static func _add_x_edge_specs(specs: Array, start: Vector3, end: Vector3, thickness: float) -> void:
	var length := start.distance_to(end)
	var center := (start + end) * 0.5
	specs.append({
		"center": center,
		"size": Vector3(max(length, thickness), thickness, thickness),
		"rotation_degrees": Vector3.ZERO,
	})


static func _add_z_edge_specs(specs: Array, start: Vector3, end: Vector3, thickness: float) -> void:
	var length := start.distance_to(end)
	var center := (start + end) * 0.5
	specs.append({
		"center": center,
		"size": Vector3(thickness, thickness, max(length, thickness)),
		"rotation_degrees": Vector3.ZERO,
	})


static func _add_y_edge_specs(specs: Array, start: Vector3, end: Vector3, thickness: float) -> void:
	var length := start.distance_to(end)
	var center := (start + end) * 0.5
	specs.append({
		"center": center,
		"size": Vector3(thickness, max(length, thickness), thickness),
		"rotation_degrees": Vector3.ZERO,
	})
