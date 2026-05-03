class_name GameObjectRecord
extends RefCounted

const ROTATION_STEP_COUNT := 6

var id := ""
var archetype_id := ""
var label := ""
var gender := "male"
var visual_id := ""
var render_kind := ""
var render_size := Vector3.ONE
var preview_bounds_size := Vector3.ONE
var interaction_bounds_size := Vector3.ONE
var color := Color.WHITE
var unique := false
var current_cell: Dictionary = {}
var instance_index := 0
var base_yaw_degrees := 0.0
var rotation_step := 0
var movable := false
var blocks_movement := false
var move_speed_feet_per_second := 0.0


static func create(
	id: String,
	archetype_id: String,
	label: String,
	gender: String,
	visual_id: String,
	render_kind: String,
	render_size: Vector3,
	preview_bounds_size: Vector3,
	interaction_bounds_size: Vector3,
	color: Color,
	unique: bool,
	current_cell: Dictionary,
	instance_index: int,
	base_yaw_degrees: float = 0.0,
	rotation_step: int = 0,
	movable: bool = false,
	blocks_movement: bool = false,
	move_speed_feet_per_second: float = 0.0
):
	var record := new()
	record.id = id
	record.archetype_id = archetype_id
	record.label = label
	record.gender = gender
	record.visual_id = visual_id
	record.render_kind = render_kind
	record.render_size = render_size
	record.preview_bounds_size = preview_bounds_size
	record.interaction_bounds_size = interaction_bounds_size
	record.color = color
	record.unique = unique
	record.current_cell = current_cell.duplicate(true)
	record.instance_index = instance_index
	record.base_yaw_degrees = base_yaw_degrees
	record.rotation_step = posmod(rotation_step, ROTATION_STEP_COUNT)
	record.movable = movable
	record.blocks_movement = blocks_movement
	record.move_speed_feet_per_second = move_speed_feet_per_second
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
