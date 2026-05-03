class_name PaintPreviewView
extends Node3D

const OutlineMeshBuilderScript := preload("res://src/paint/outline_mesh_builder.gd")
const ObjectUtilScript := preload("res://src/objects/object_util.gd")
const ObjectVisualLibraryScript := preload("res://src/objects/object_visual_library.gd")

@export var stroke_thickness := HexGridMath.DEFAULT_STROKE_WIDTH
@export var preview_alpha := 0.5

var _preview_mesh: MeshInstance3D
var _edge_nodes: Array[MeshInstance3D] = []
var _active_brush
var _arrow_shaft: MeshInstance3D
var _arrow_head: MeshInstance3D


func set_preview(brush, world_position: Vector3) -> void:
	if brush == null:
		hide_preview()
		return

	_ensure_preview_mesh(brush)
	_ensure_edges(brush)
	_ensure_arrow()
	_active_brush = brush
	position = world_position
	rotation_degrees = Vector3(0.0, _brush_yaw_degrees(brush), 0.0)
	_apply_arrow(ObjectUtilScript.value(brush, "preview_bounds_size", Vector3.ONE))


func hide_preview() -> void:
	_active_brush = null
	if _preview_mesh != null:
		_preview_mesh.visible = false
	for edge in _edge_nodes:
		edge.visible = false
	if _arrow_shaft != null:
		_arrow_shaft.visible = false
	if _arrow_head != null:
		_arrow_head.visible = false


func clear_rotation() -> void:
	rotation = Vector3.ZERO


func _ensure_preview_mesh(brush) -> void:
	if _preview_mesh == null:
		_preview_mesh = MeshInstance3D.new()
		_preview_mesh.name = "PreviewObject"
		_preview_mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(_preview_mesh)

	var render_kind := str(ObjectUtilScript.value(brush, "render_kind", ObjectVisualLibraryScript.RENDER_KIND_BOX_PLACEHOLDER))
	if render_kind != ObjectVisualLibraryScript.RENDER_KIND_BOX_PLACEHOLDER:
		push_warning("Unsupported preview render kind '%s'; using box placeholder." % render_kind)

	var box_mesh := BoxMesh.new()
	box_mesh.size = ObjectUtilScript.value(brush, "render_size", Vector3.ONE)
	_preview_mesh.mesh = box_mesh

	var material := StandardMaterial3D.new()
	var color: Color = ObjectUtilScript.value(brush, "color", Color.WHITE)
	color.a = preview_alpha
	material.albedo_color = color
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_preview_mesh.material_override = material
	_preview_mesh.visible = true


func _ensure_edges(brush) -> void:
	var preview_bounds_size: Vector3 = ObjectUtilScript.value(brush, "preview_bounds_size", Vector3.ONE)
	var specs := OutlineMeshBuilderScript.box_edge_specs(preview_bounds_size, stroke_thickness)
	while _edge_nodes.size() < specs.size():
		var edge := MeshInstance3D.new()
		edge.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(edge)
		_edge_nodes.append(edge)

	for index in range(specs.size()):
		var edge_node := _edge_nodes[index]
		var spec: Dictionary = specs[index]
		var box_mesh := BoxMesh.new()
		box_mesh.size = spec["size"]
		edge_node.mesh = box_mesh
		edge_node.position = spec["center"]
		edge_node.rotation_degrees = spec["rotation_degrees"]
		var material := StandardMaterial3D.new()
		material.albedo_color = Color.YELLOW
		material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		edge_node.material_override = material
		edge_node.visible = true

	for index in range(specs.size(), _edge_nodes.size()):
		_edge_nodes[index].visible = false

	for index in range(specs.size()):
		_edge_nodes[index].visible = true


func _ensure_arrow() -> void:
	if _arrow_shaft == null:
		_arrow_shaft = MeshInstance3D.new()
		_arrow_shaft.name = "PreviewArrowShaft"
		_arrow_shaft.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(_arrow_shaft)

	if _arrow_head == null:
		_arrow_head = MeshInstance3D.new()
		_arrow_head.name = "PreviewArrowHead"
		_arrow_head.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(_arrow_head)


func _apply_arrow(brush_size: Vector3) -> void:
	var arrow_material := StandardMaterial3D.new()
	arrow_material.albedo_color = Color(1.0, 0.62, 0.12)
	arrow_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED

	var max_footprint: float = maxf(brush_size.x, brush_size.z)
	var shaft_length: float = clampf(max_footprint * 0.45, 0.5, 1.15)
	var head_length: float = clampf(max_footprint * 0.16, 0.22, 0.35)
	var arrow_lift: float = brush_size.y * 0.5 + maxf(stroke_thickness * 2.0, 0.16)

	var shaft_mesh := CylinderMesh.new()
	shaft_mesh.top_radius = 0.045
	shaft_mesh.bottom_radius = 0.045
	shaft_mesh.height = shaft_length
	shaft_mesh.radial_segments = 12
	_arrow_shaft.mesh = shaft_mesh
	_arrow_shaft.position = Vector3(0.0, arrow_lift, shaft_length * 0.5)
	_arrow_shaft.rotation_degrees = Vector3(90.0, 0.0, 0.0)
	_arrow_shaft.material_override = arrow_material
	_arrow_shaft.visible = true

	var head_mesh := CylinderMesh.new()
	head_mesh.top_radius = 0.0
	head_mesh.bottom_radius = 0.14
	head_mesh.height = head_length
	head_mesh.radial_segments = 16
	_arrow_head.mesh = head_mesh
	_arrow_head.position = Vector3(0.0, arrow_lift, shaft_length + head_length * 0.5)
	_arrow_head.rotation_degrees = Vector3(90.0, 0.0, 0.0)
	_arrow_head.material_override = arrow_material
	_arrow_head.visible = true


func _brush_yaw_degrees(brush) -> float:
	var base_yaw := float(ObjectUtilScript.value(brush, "base_yaw_degrees", 0.0))
	var rotation_step := int(ObjectUtilScript.value(brush, "rotation_step", 0))
	return base_yaw + float(rotation_step) * 60.0
