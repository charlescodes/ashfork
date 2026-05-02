class_name PaintBrushPalette
extends RefCounted

var _brushes: Array = []
var _index := 0


func add_brush(brush) -> void:
	if brush == null:
		return

	_brushes.append(brush)


func is_empty() -> bool:
	return _brushes.is_empty()


func count() -> int:
	return _brushes.size()


func current_brush():
	if _brushes.is_empty():
		return null

	_index = clampi(_index, 0, _brushes.size() - 1)
	return _brushes[_index]


func current_index() -> int:
	if _brushes.is_empty():
		return -1

	_index = clampi(_index, 0, _brushes.size() - 1)
	return _index


func cycle_next():
	return _cycle(1)


func cycle_previous():
	return _cycle(-1)


func brush_labels() -> PackedStringArray:
	var labels := PackedStringArray()
	for brush in _brushes:
		labels.append(brush.label)
	return labels


func get_brush_at(index: int):
	if _brushes.is_empty():
		return null

	return _brushes[clampi(index, 0, _brushes.size() - 1)]


func _cycle(step: int):
	if _brushes.is_empty():
		return null

	_index = posmod(_index + step, _brushes.size())
	return _brushes[_index]
