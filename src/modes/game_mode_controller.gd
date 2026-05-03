class_name GameModeController
extends RefCounted

const MODE_HEX_INSPECTOR := "hex_inspector"
const MODE_INTERACT := "interact"
const MODE_PAINT := "paint"

var _modes: Array[Dictionary] = [
	{
		"id": MODE_HEX_INSPECTOR,
		"label": "Hex Tile Inspector",
	},
	{
		"id": MODE_INTERACT,
		"label": "Interact",
	},
	{
		"id": MODE_PAINT,
		"label": "Paint",
	},
]
var _index := 0


func current_mode_id() -> String:
	return str(_current_mode().get("id", MODE_HEX_INSPECTOR))


func current_mode_label() -> String:
	return str(_current_mode().get("label", "Hex Tile Inspector"))


func current_index() -> int:
	if _modes.is_empty():
		return -1

	_index = clampi(_index, 0, _modes.size() - 1)
	return _index


func mode_count() -> int:
	return _modes.size()


func is_mode(mode_id: String) -> bool:
	return current_mode_id() == mode_id


func cycle_next() -> String:
	if _modes.is_empty():
		return ""

	_index = posmod(_index + 1, _modes.size())
	return current_mode_id()


func cycle_previous() -> String:
	if _modes.is_empty():
		return ""

	_index = posmod(_index - 1, _modes.size())
	return current_mode_id()


func get_snapshot() -> Dictionary:
	return {
		"mode_id": current_mode_id(),
		"label": current_mode_label(),
		"index": current_index(),
		"count": mode_count(),
	}


func _current_mode() -> Dictionary:
	if _modes.is_empty():
		return {}

	_index = clampi(_index, 0, _modes.size() - 1)
	return _modes[_index]
