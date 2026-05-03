class_name GameObjectArchetypeCatalog
extends RefCounted

const GameObjectRecordScript := preload("res://src/objects/game_object_record.gd")
const ObjectVisualLibraryScript := preload("res://src/objects/object_visual_library.gd")
const PaintBrushPaletteScript := preload("res://src/paint/paint_brush_palette.gd")
const PaintBrushScript := preload("res://src/paint/paint_brush.gd")

const WALK_SPEED_FEET_PER_SECOND := 4.4

var _archetypes: Dictionary = {}
var _ordered_ids: Array[String] = []
var _visual_library


func _init(visual_library = null) -> void:
	_visual_library = visual_library if visual_library != null else ObjectVisualLibraryScript.new()
	add_archetype(
		"pc",
		"PC",
		true,
		"male",
		"pc",
		true,
		false,
		WALK_SPEED_FEET_PER_SECOND
	)
	add_archetype(
		"npc",
		"NPC",
		false,
		"male",
		"npc",
		true,
		false,
		WALK_SPEED_FEET_PER_SECOND
	)
	add_archetype(
		"wall_long",
		"Long Wall",
		false,
		"",
		"wall_long",
		false,
		true
	)
	add_archetype(
		"wall_medium",
		"Medium Wall",
		false,
		"",
		"wall_medium",
		false,
		true
	)
	add_archetype(
		"wall_short",
		"Short Wall",
		false,
		"",
		"wall_short",
		false,
		true
	)
	add_archetype(
		"obstacle",
		"Obstacle",
		false,
		"",
		"obstacle",
		false,
		true
	)


func add_archetype(
	archetype_id: String,
	label: String,
	unique: bool,
	gender: String,
	visual_id: String,
	movable: bool = false,
	blocks_movement: bool = false,
	move_speed_feet_per_second: float = 0.0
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
		"visual_id": visual_id,
		"movable": movable,
		"blocks_movement": blocks_movement,
		"move_speed_feet_per_second": move_speed_feet_per_second,
	}


func has_archetype(archetype_id: String) -> bool:
	return _archetypes.has(archetype_id)


func get_archetype(archetype_id: String) -> Dictionary:
	if not _archetypes.has(archetype_id):
		return {}

	var archetype := (_archetypes[archetype_id] as Dictionary).duplicate(true)
	var visual := _visual_spec_for_archetype(archetype)
	_apply_visual_spec(archetype, visual)
	return archetype


func get_visual_library():
	return _visual_library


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
		str(archetype.get("visual_id", "")),
		str(archetype.get("render_kind", "")),
		archetype.get("render_size", Vector3.ONE),
		archetype.get("preview_bounds_size", Vector3.ONE),
		archetype.get("interaction_bounds_size", Vector3.ONE),
		archetype.get("color", Color.WHITE),
		float(archetype.get("base_yaw_degrees", 0.0)),
		0,
		bool(archetype.get("movable", false)),
		bool(archetype.get("blocks_movement", false)),
		float(archetype.get("move_speed_feet_per_second", 0.0))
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
		str(archetype.get("visual_id", "")),
		str(archetype.get("render_kind", "")),
		archetype.get("render_size", Vector3.ONE),
		archetype.get("preview_bounds_size", Vector3.ONE),
		archetype.get("interaction_bounds_size", Vector3.ONE),
		archetype.get("color", Color.WHITE),
		bool(archetype.get("unique", false)),
		current_cell,
		instance_index,
		float(archetype.get("base_yaw_degrees", 0.0)),
		rotation_step,
		bool(archetype.get("movable", false)),
		bool(archetype.get("blocks_movement", false)),
		float(archetype.get("move_speed_feet_per_second", 0.0))
	)


func _visual_spec_for_archetype(archetype: Dictionary) -> Dictionary:
	var visual_id := str(archetype.get("visual_id", ""))
	if _visual_library == null:
		return {}

	if not _visual_library.has_visual(visual_id):
		push_warning("Archetype '%s' references missing visual '%s'; using missing_visual." % [
			str(archetype.get("archetype_id", "")),
			visual_id,
		])

	return _visual_library.get_spec(visual_id)


func _apply_visual_spec(archetype: Dictionary, visual: Dictionary) -> void:
	archetype["visual_id"] = str(visual.get("visual_id", ObjectVisualLibraryScript.VISUAL_MISSING))
	archetype["render_kind"] = str(visual.get("render_kind", ObjectVisualLibraryScript.RENDER_KIND_BOX_PLACEHOLDER))
	archetype["render_size"] = visual.get("render_size", Vector3.ONE)
	archetype["preview_bounds_size"] = visual.get("preview_bounds_size", Vector3.ONE)
	archetype["interaction_bounds_size"] = visual.get("interaction_bounds_size", Vector3.ONE)
	archetype["color"] = visual.get("color", Color(1.0, 0.0, 0.0))
	archetype["base_yaw_degrees"] = float(visual.get("base_yaw_degrees", 0.0))
