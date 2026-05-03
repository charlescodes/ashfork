class_name ObjectInteractionController
extends RefCounted

const InteractionConstantsScript := preload("res://src/interaction/interaction_constants.gd")
const ObjectUtilScript := preload("res://src/objects/object_util.gd")

const MAX_PICK_HITS := 8
const PICK_RAY_LENGTH := 10000.0
const CONTENTION_DISTANCE_FEET := 0.01

var _selected_object_id := ""
var _last_contention_warning := ""


func select_object(object_id: String) -> void:
	_selected_object_id = object_id


func clear_selection() -> void:
	_selected_object_id = ""


func get_selected_object_id() -> String:
	return _selected_object_id


func has_selection() -> bool:
	return _selected_object_id != ""


func get_last_contention_warning() -> String:
	return _last_contention_warning


func get_debug_snapshot(world_state = null) -> Dictionary:
	var selected_name := "none"
	if world_state != null and _selected_object_id != "":
		var object = world_state.get_object(_selected_object_id)
		if object != null:
			selected_name = _object_title(object)

	return {
		"selected_object_id": _selected_object_id,
		"selected_object_name": selected_name,
		"last_contention_warning": _last_contention_warning,
	}


func pick_object(camera: Camera3D, cursor_position: Vector2, world_state = null) -> Dictionary:
	if camera == null or camera.get_world_3d() == null:
		clear_selection()
		return {"ok": false, "object_id": ""}

	var ray_origin := camera.project_ray_origin(cursor_position)
	var ray_target := ray_origin + camera.project_ray_normal(cursor_position) * PICK_RAY_LENGTH
	var space_state := camera.get_world_3d().direct_space_state
	var excluded_rids: Array[RID] = []
	var candidates: Array = []

	for _index in range(MAX_PICK_HITS):
		var query := PhysicsRayQueryParameters3D.create(ray_origin, ray_target)
		query.collision_mask = InteractionConstantsScript.OBJECT_PICK_MASK
		query.collide_with_areas = true
		query.collide_with_bodies = false
		query.exclude = excluded_rids

		var hit := space_state.intersect_ray(query)
		if hit.is_empty():
			break

		var hit_rid: RID = hit.get("rid", RID())
		if hit_rid.is_valid():
			excluded_rids.append(hit_rid)

		var object_id := _object_id_from_collider(hit.get("collider", null))
		if object_id == "":
			continue
		if world_state != null and world_state.get_object(object_id) == null:
			continue

		candidates.append({
			"object_id": object_id,
			"distance": ray_origin.distance_to(hit.get("position", ray_origin)),
			"position": hit.get("position", ray_origin),
		})

	var result := resolve_pick_candidates(candidates, cursor_position, true)
	if bool(result.get("ok", false)):
		select_object(str(result.get("object_id", "")))
	else:
		clear_selection()

	return result


func resolve_pick_candidates(candidates: Array, cursor_position: Vector2 = Vector2.ZERO, log_contention: bool = true) -> Dictionary:
	_last_contention_warning = ""
	var valid_candidates: Array = []
	for candidate in candidates:
		if not (candidate is Dictionary):
			continue

		var candidate_data: Dictionary = candidate
		var object_id := str(candidate_data.get("object_id", "")).strip_edges()
		if object_id == "":
			continue

		valid_candidates.append({
			"object_id": object_id,
			"distance": float(candidate_data.get("distance", 0.0)),
			"position": candidate_data.get("position", Vector3.ZERO),
		})

	if valid_candidates.is_empty():
		return {"ok": false, "object_id": "", "hits": []}

	valid_candidates.sort_custom(Callable(self, "_sort_pick_candidate"))
	var selected: Dictionary = valid_candidates[0]
	var selected_distance := float(selected.get("distance", 0.0))
	var contenders: PackedStringArray = []
	for candidate in valid_candidates:
		if absf(float(candidate.get("distance", 0.0)) - selected_distance) <= CONTENTION_DISTANCE_FEET:
			contenders.append(str(candidate.get("object_id", "")))

	if contenders.size() > 1:
		# TODO: Replace this temporary stacked-object contention heuristic with an explicit chooser.
		_last_contention_warning = "Object pick contention: selected=%s contenders=%s cursor=(%.1f, %.1f) distance=%.4f" % [
			str(selected.get("object_id", "")),
			", ".join(contenders),
			cursor_position.x,
			cursor_position.y,
			selected_distance,
		]
		if log_contention:
			push_warning(_last_contention_warning)

	return {
		"ok": true,
		"object_id": str(selected.get("object_id", "")),
		"hits": valid_candidates,
		"contender_ids": contenders,
		"distance": selected_distance,
	}


func _sort_pick_candidate(left: Dictionary, right: Dictionary) -> bool:
	var left_distance := float(left.get("distance", 0.0))
	var right_distance := float(right.get("distance", 0.0))
	if not is_equal_approx(left_distance, right_distance):
		return left_distance < right_distance

	return str(left.get("object_id", "")) < str(right.get("object_id", ""))


func _object_id_from_collider(collider) -> String:
	var node := collider as Node
	while node != null:
		if node.has_meta(InteractionConstantsScript.OBJECT_ID_META):
			return str(node.get_meta(InteractionConstantsScript.OBJECT_ID_META, "")).strip_edges()
		node = node.get_parent()

	return ""


func _object_title(object) -> String:
	if object == null:
		return "none"
	if object.has_method("display_name"):
		return str(object.display_name())
	return str(ObjectUtilScript.value(object, "label", ObjectUtilScript.value(object, "id", "unknown")))
