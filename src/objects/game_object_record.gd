class_name GameObjectRecord
extends RefCounted

const ROTATION_STEP_COUNT := 6

var id := ""
var archetype_id := ""
var label := ""
var gender := "male"
var size := Vector3(2.0, 6.0, 2.0)
var color := Color.WHITE
var unique := false
var current_cell: Dictionary = {}
var instance_index := 0
var base_yaw_degrees := 0.0
var rotation_step := 0


static func create(
	id: String,
	archetype_id: String,
	label: String,
	gender: String,
	size: Vector3,
	color: Color,
	unique: bool,
	current_cell: Dictionary,
	instance_index: int,
	base_yaw_degrees: float = 0.0,
	rotation_step: int = 0
):
	var record := new()
	record.id = id
	record.archetype_id = archetype_id
	record.label = label
	record.gender = gender
	record.size = size
	record.color = color
	record.unique = unique
	record.current_cell = current_cell.duplicate(true)
	record.instance_index = instance_index
	record.base_yaw_degrees = base_yaw_degrees
	record.rotation_step = posmod(rotation_step, ROTATION_STEP_COUNT)
	return record


func display_name() -> String:
	if unique:
		return label

	return "%s %d" % [label, instance_index]


func summary_text() -> String:
	var gender_text := gender.strip_edges()
	if current_cell.is_empty():
		return display_name() if gender_text == "" else "%s (%s)" % [display_name(), gender_text]

	if gender_text == "":
		return "%s row=%d col=%d" % [
			display_name(),
			int(current_cell.get("row", -1)),
			int(current_cell.get("column", -1)),
		]

	return "%s (%s) row=%d col=%d" % [
		display_name(),
		gender_text,
		int(current_cell.get("row", -1)),
		int(current_cell.get("column", -1)),
	]
