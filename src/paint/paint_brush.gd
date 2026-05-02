class_name PaintBrush
extends RefCounted

var archetype_id := ""
var label := ""
var unique := false
var gender := "male"
var size := Vector3(2.0, 6.0, 2.0)
var color := Color.WHITE
var base_yaw_degrees := 0.0
var rotation_step := 0


static func create(
	archetype_id: String,
	label: String,
	unique: bool,
	gender: String,
	size: Vector3,
	color: Color,
	base_yaw_degrees: float = 0.0,
	rotation_step: int = 0
):
	var brush := new()
	brush.archetype_id = archetype_id
	brush.label = label
	brush.unique = unique
	brush.gender = gender
	brush.size = size
	brush.color = color
	brush.base_yaw_degrees = base_yaw_degrees
	brush.rotation_step = rotation_step
	return brush
