class_name GameObjectArchetypeCatalog
extends RefCounted

const GameObjectRecordScript := preload("res://src/objects/game_object_record.gd")
const PaintBrushPaletteScript := preload("res://src/paint/paint_brush_palette.gd")
const PaintBrushScript := preload("res://src/paint/paint_brush.gd")

const SQRT3 := 1.7320508075688772
const WALL_COLOR := Color(0.64, 0.48, 0.30)
const WALL_HEIGHT_FEET := 8.0
const WALL_WIDTH_FEET := 0.5
const WALL_LONG_LENGTH_FEET := 2.0
const WALL_SHORT_LENGTH_FEET := SQRT3

var _archetypes: Dictionary = {}
var _ordered_ids: Array[String] = []


func _init() -> void:
	add_archetype(
		"pc",
		"PC",
		true,
		"male",
		Vector3(2.0, 6.0, 2.0),
		Color(0.55, 0.75, 1.0)
	)
	add_archetype(
		"npc",
		"NPC",
		false,
		"male",
		Vector3(2.0, 6.0, 2.0),
		Color(0.55, 0.55, 0.55)
	)
	add_archetype(
		"wall_long",
		"Long Wall",
		false,
		"",
		Vector3(WALL_WIDTH_FEET, WALL_HEIGHT_FEET, WALL_LONG_LENGTH_FEET),
		WALL_COLOR,
		0.0
	)
	add_archetype(
		"wall_short",
		"Short Wall",
		false,
		"",
		Vector3(WALL_WIDTH_FEET, WALL_HEIGHT_FEET, WALL_SHORT_LENGTH_FEET),
		WALL_COLOR,
		90.0
	)


func add_archetype(
	archetype_id: String,
	label: String,
	unique: bool,
	gender: String,
	size: Vector3,
	color: Color,
	base_yaw_degrees: float = 0.0
) -> void:
	if archetype_id == "":
		return

	if not _archetypes.has(archetype_id):
		_ordered_ids.append(archetype_id)

	_archetypes[archetype_id] = {
		"archetype_id": archetype_id,
		"label": label,
		"unique": unique,
		"gender": gender,
		"size": size,
		"color": color,
		"base_yaw_degrees": base_yaw_degrees,
	}


func has_archetype(archetype_id: String) -> bool:
	return _archetypes.has(archetype_id)


func get_archetype(archetype_id: String) -> Dictionary:
	if not _archetypes.has(archetype_id):
		return {}

	return (_archetypes[archetype_id] as Dictionary).duplicate(true)


func ordered_ids() -> PackedStringArray:
	var ids := PackedStringArray()
	for archetype_id in _ordered_ids:
		ids.append(archetype_id)
	return ids


func create_brush_palette():
	var palette = PaintBrushPaletteScript.new()
	for archetype_id in _ordered_ids:
		palette.add_brush(create_brush(archetype_id))
	return palette


func create_brush(archetype_id: String):
	var archetype := get_archetype(archetype_id)
	if archetype.is_empty():
		return null

	return PaintBrushScript.create(
		archetype_id,
		str(archetype.get("label", "")),
		bool(archetype.get("unique", false)),
		str(archetype.get("gender", "male")),
		archetype.get("size", Vector3(2.0, 6.0, 2.0)),
		archetype.get("color", Color.WHITE),
		float(archetype.get("base_yaw_degrees", 0.0))
	)


func create_record(
	object_id: String,
	archetype_id: String,
	current_cell: Dictionary,
	instance_index: int,
	rotation_step: int = 0
):
	var archetype := get_archetype(archetype_id)
	if archetype.is_empty():
		return null

	return GameObjectRecordScript.create(
		object_id,
		archetype_id,
		str(archetype.get("label", "")),
		str(archetype.get("gender", "male")),
		archetype.get("size", Vector3(2.0, 6.0, 2.0)),
		archetype.get("color", Color.WHITE),
		bool(archetype.get("unique", false)),
		current_cell,
		instance_index,
		float(archetype.get("base_yaw_degrees", 0.0)),
		rotation_step
	)
