class_name PaintedObjectView
extends Node3D

const ObjectUtilScript := preload("res://src/objects/object_util.gd")

var _mesh_instance: MeshInstance3D
var _object


func _ready() -> void:
	_ensure_mesh()


func configure(object) -> void:
	_object = object
	_ensure_mesh()
	_apply_mesh()


func update_size_and_color() -> void:
	_ensure_mesh()
	_apply_mesh()


func set_world_position(world_position: Vector3) -> void:
	position = world_position


func _ensure_mesh() -> void:
	if _mesh_instance != null:
		return

	_mesh_instance = MeshInstance3D.new()
	_mesh_instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	add_child(_mesh_instance)


func _apply_mesh() -> void:
	if _mesh_instance == null or _object == null:
		return

	var box_mesh := BoxMesh.new()
	box_mesh.size = ObjectUtilScript.value(_object, "size", Vector3(2.0, 6.0, 2.0))
	_mesh_instance.mesh = box_mesh
	rotation_degrees = Vector3(0.0, _object_yaw_degrees(), 0.0)

	var material := StandardMaterial3D.new()
	material.albedo_color = ObjectUtilScript.value(_object, "color", Color.WHITE)
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_mesh_instance.material_override = material


func _object_yaw_degrees() -> float:
	var base_yaw := float(ObjectUtilScript.value(_object, "base_yaw_degrees", 0.0))
	var rotation_step := int(ObjectUtilScript.value(_object, "rotation_step", 0))
	return base_yaw + float(rotation_step) * 60.0
