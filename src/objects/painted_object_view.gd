class_name PaintedObjectView
extends Node3D

const InteractionConstantsScript := preload("res://src/interaction/interaction_constants.gd")
const ObjectUtilScript := preload("res://src/objects/object_util.gd")
const ObjectVisualLibraryScript := preload("res://src/objects/object_visual_library.gd")

var _mesh_instance: MeshInstance3D
var _pick_area: Area3D
var _pick_shape: CollisionShape3D
var _object


func _ready() -> void:
	_ensure_nodes()


func configure(object) -> void:
	_object = object
	_ensure_nodes()
	_apply_object()


func update_visual_and_pick_shape() -> void:
	_ensure_nodes()
	_apply_object()


func set_world_position(world_position: Vector3) -> void:
	position = world_position


func _ensure_nodes() -> void:
	if _mesh_instance != null:
		return

	_mesh_instance = MeshInstance3D.new()
	_mesh_instance.name = "RenderedObject"
	_mesh_instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	add_child(_mesh_instance)

	_pick_area = Area3D.new()
	_pick_area.name = "ObjectPickArea"
	_pick_area.collision_layer = InteractionConstantsScript.OBJECT_PICK_LAYER
	_pick_area.collision_mask = 0
	add_child(_pick_area)

	_pick_shape = CollisionShape3D.new()
	_pick_shape.name = "ObjectPickShape"
	_pick_area.add_child(_pick_shape)


func _apply_object() -> void:
	if _mesh_instance == null or _object == null:
		return

	_apply_mesh()
	_apply_pick_area()
	rotation_degrees = Vector3(0.0, _object_yaw_degrees(), 0.0)


func _apply_mesh() -> void:
	var render_kind := str(ObjectUtilScript.value(_object, "render_kind", ObjectVisualLibraryScript.RENDER_KIND_BOX_PLACEHOLDER))
	if render_kind != ObjectVisualLibraryScript.RENDER_KIND_BOX_PLACEHOLDER:
		push_warning("Unsupported render kind '%s'; using box placeholder." % render_kind)

	var box_mesh := BoxMesh.new()
	box_mesh.size = ObjectUtilScript.value(_object, "render_size", Vector3.ONE)
	_mesh_instance.mesh = box_mesh

	var material := StandardMaterial3D.new()
	material.albedo_color = ObjectUtilScript.value(_object, "color", Color.WHITE)
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_mesh_instance.material_override = material


func _apply_pick_area() -> void:
	var object_id := str(ObjectUtilScript.value(_object, "id", ""))
	_pick_area.set_meta(InteractionConstantsScript.OBJECT_ID_META, object_id)

	var shape := BoxShape3D.new()
	shape.size = ObjectUtilScript.value(_object, "interaction_bounds_size", Vector3.ONE)
	_pick_shape.shape = shape


func _object_yaw_degrees() -> float:
	var base_yaw := float(ObjectUtilScript.value(_object, "base_yaw_degrees", 0.0))
	var rotation_step := int(ObjectUtilScript.value(_object, "rotation_step", 0))
	return base_yaw + float(rotation_step) * 60.0
