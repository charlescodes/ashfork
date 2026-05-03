class_name DebugOverlayFormatter
extends RefCounted

const ObjectUtilScript := preload("res://src/objects/object_util.gd")


static func format_camera_panel(
	camera_position: Vector3,
	rig_position: Vector3,
	height_feet: float,
	pitch_degrees: float,
	yaw_degrees: float
) -> String:
	var text := ""
	text += "Camera\n"
	text += "pos: (%.2f, %.2f, %.2f)\n" % [camera_position.x, camera_position.y, camera_position.z]
	text += "rig: (%.2f, %.2f, %.2f)\n" % [rig_position.x, rig_position.y, rig_position.z]
	text += "height: %.2f ft\n" % height_feet
	text += "pitch: %.2f deg\n" % pitch_degrees
	text += "yaw: %.2f deg" % yaw_degrees
	return text


static func format_mode_panel(
	mode_id: String,
	mode_label: String,
	mode_index: int,
	mode_count: int,
	cell: Dictionary,
	occupants: Array,
	brush,
	brush_index: int,
	brush_count: int,
	paint_rotation_step: int = 0,
	paint_yaw_degrees: float = 0.0,
	interaction_snapshot: Dictionary = {}
) -> String:
	var text := ""
	text += "Mode\n"
	text += "current: %s (%d/%d)\n" % [
		mode_label,
		mode_index + 1,
		max(mode_count, 1),
	]

	if mode_id == "paint":
		text += _format_paint_details(brush, brush_index, brush_count, paint_rotation_step, paint_yaw_degrees)
		return text.strip_edges()

	if mode_id == "interact":
		text += _format_interact_details(interaction_snapshot)
		return text.strip_edges()

	text += _format_inspector_details(cell, occupants)
	return text.strip_edges()


static func format_world_panel(
	map_name: String,
	object_count: int,
	object_counts: Dictionary
) -> String:
	var text := ""
	text += "World\n"
	text += "map: %s\n" % ("default" if map_name.strip_edges() == "" else map_name)
	text += "objects: %d\n" % object_count
	text += "counts: %s" % _format_counts(object_counts)
	return text


static func format_controls_panel() -> String:
	var text := ""
	text += "Controls\n"
	text += "; debug menu | Ctrl+M map | ' cycle inspector/interact/paint | RMB drag pan\n"
	text += "Shift=half pan | +/- pitch | [ ] height | ESC quit\n"
	text += "interact: LMB object menu, Rotate/Move | paint: , . brush | U/O rotate | Ctrl+LMB place"
	return text


static func _format_inspector_details(cell: Dictionary, occupants: Array) -> String:
	if cell.is_empty():
		return "cell focus: none"

	var text := ""
	text += "cell focus: row=%d col=%d\n" % [int(cell.get("row", -1)), int(cell.get("column", -1))]
	if occupants.is_empty():
		text += "occupants: none"
		return text

	text += "occupants:\n"
	for occupant in occupants:
		text += "- %s\n" % _format_occupant(occupant)

	return text.strip_edges()


static func _format_paint_details(
	brush,
	brush_index: int,
	brush_count: int,
	paint_rotation_step: int,
	paint_yaw_degrees: float
) -> String:
	var brush_text := "none"
	var unique_text := "false"
	if brush != null:
		brush_text = str(ObjectUtilScript.value(brush, "label", ""))
		unique_text = "true" if bool(ObjectUtilScript.value(brush, "unique", false)) else "false"

	var text := ""
	text += "brush: %s\n" % brush_text
	text += "brush slot: %d/%d\n" % [brush_index + 1, max(brush_count, 1)]
	text += "unique: %s\n" % unique_text
	text += "rotation: step %d/5 (%.0f deg)\n" % [paint_rotation_step, paint_yaw_degrees]
	text += "paint controls: , . cycle | U/O rotate | Ctrl+LMB place"
	return text


static func _format_interact_details(interaction_snapshot: Dictionary) -> String:
	var selected_id := str(interaction_snapshot.get("selected_object_id", ""))
	var selected_name := str(interaction_snapshot.get("selected_object_name", "none"))
	var text := ""
	text += "selected: %s\n" % selected_name
	if selected_id != "":
		text += "selected id: %s\n" % selected_id
	text += "controls: LMB object menu, Rotate/Move"
	return text


static func _format_counts(object_counts: Dictionary) -> String:
	if object_counts.is_empty():
		return "none"

	var entries: PackedStringArray = []
	var keys: Array = object_counts.keys()
	keys.sort()
	for key in keys:
		entries.append("%s:%d" % [str(key), int(object_counts[key])])

	return ", ".join(entries)


static func _format_occupant(occupant) -> String:
	if occupant == null:
		return "unknown"

	return str(occupant.summary_text())
