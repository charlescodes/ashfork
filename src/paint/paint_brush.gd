class_name PaintBrush
extends RefCounted

var archetype_id := ""
var label := ""
var unique := false
var gender := "male"
var visual_id := ""
var render_kind := ""
var render_size := Vector3.ONE
var preview_bounds_size := Vector3.ONE
var interaction_bounds_size := Vector3.ONE
var color := Color.WHITE
var base_yaw_degrees := 0.0
var rotation_step := 0


static func create(
	archetype_id: String,
	label: String,
	unique: bool,
	gender: String,
	visual_id: String,
	render_kind: String,
	render_size: Vector3,
	preview_bounds_size: Vector3,
	interaction_bounds_size: Vector3,
	color: Color,
	base_yaw_degrees: float = 0.0,
	rotation_step: int = 0
):
	var brush := new()
	brush.archetype_id = archetype_id
	brush.label = label
	brush.unique = unique
	brush.gender = gender
	brush.visual_id = visual_id
	brush.render_kind = render_kind
	brush.render_size = render_size
	brush.preview_bounds_size = preview_bounds_size
	brush.interaction_bounds_size = interaction_bounds_size
	brush.color = color
	brush.base_yaw_degrees = base_yaw_degrees
	brush.rotation_step = rotation_step
	return brush
