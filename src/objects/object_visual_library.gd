class_name ObjectVisualLibrary
extends RefCounted

const RENDER_KIND_BOX_PLACEHOLDER := "box_placeholder"
const VISUAL_MISSING := "missing_visual"
const SQRT3 := 1.7320508075688772

const WALL_COLOR := Color(0.64, 0.48, 0.30)
const OBSTACLE_COLOR := Color(0.48, 0.18, 0.12)

var _specs: Dictionary = {}


func _init() -> void:
	add_box_visual(
		"pc",
		Vector3(2.0, 6.0, 2.0),
		Color(0.55, 0.75, 1.0)
	)
	add_box_visual(
		"npc",
		Vector3(2.0, 6.0, 2.0),
		Color(0.55, 0.55, 0.55)
	)
	add_box_visual(
		"wall_long",
		Vector3(0.5, 8.0, 2.0),
		WALL_COLOR
	)
	add_box_visual(
		"wall_medium",
		Vector3(0.5, 8.0, 1.0 + SQRT3 * 0.5),
		WALL_COLOR,
		15.0
	)
	add_box_visual(
		"wall_short",
		Vector3(0.5, 8.0, SQRT3),
		WALL_COLOR,
		90.0
	)
	add_box_visual(
		"obstacle",
		Vector3(1.6, 3.0, 1.6),
		OBSTACLE_COLOR
	)
	add_box_visual(
		VISUAL_MISSING,
		Vector3.ONE,
		Color(1.0, 0.0, 0.0)
	)


func add_box_visual(
	visual_id: String,
	render_size: Vector3,
	color: Color,
	base_yaw_degrees: float = 0.0,
	preview_bounds_size: Vector3 = Vector3.ZERO,
	interaction_bounds_size: Vector3 = Vector3.ZERO
) -> void:
	if visual_id.strip_edges() == "":
		return

	var resolved_preview_size := preview_bounds_size
	if resolved_preview_size == Vector3.ZERO:
		resolved_preview_size = render_size

	var resolved_interaction_size := interaction_bounds_size
	if resolved_interaction_size == Vector3.ZERO:
		resolved_interaction_size = render_size

	_specs[visual_id] = {
		"visual_id": visual_id,
		"render_kind": RENDER_KIND_BOX_PLACEHOLDER,
		"render_size": render_size,
		"preview_bounds_size": resolved_preview_size,
		"interaction_bounds_size": resolved_interaction_size,
		"color": color,
		"base_yaw_degrees": base_yaw_degrees,
	}


func has_visual(visual_id: String) -> bool:
	return _specs.has(visual_id)


func get_spec(visual_id: String) -> Dictionary:
	if _specs.has(visual_id):
		return (_specs[visual_id] as Dictionary).duplicate(true)

	return (_specs[VISUAL_MISSING] as Dictionary).duplicate(true)
