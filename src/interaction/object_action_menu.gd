class_name ObjectActionMenu
extends CanvasLayer

signal rotate_requested(object_id: String)
signal move_requested(object_id: String)

const ObjectUtilScript := preload("res://src/objects/object_util.gd")
const UIWindowScript := preload("res://src/ui/ui_window.gd")

const CURSOR_OFFSET := Vector2(14.0, 14.0)
const VIEWPORT_PADDING := 8.0

var _root: Control
var _window
var _rotate_button: Button
var _move_button: Button
var _selected_object_id := ""
var _title_text := ""


func _init() -> void:
	_ensure_ui()


func _ready() -> void:
	_ensure_ui()


func open_for_object(object, cursor_position: Vector2, viewport_size: Vector2) -> void:
	_ensure_ui()
	_selected_object_id = str(ObjectUtilScript.value(object, "id", ""))
	_title_text = _object_title(object)
	_window.set_title(_title_text)
	var can_move := bool(ObjectUtilScript.value(object, "movable", false))
	_move_button.visible = can_move
	_window.custom_minimum_size = Vector2(150.0, 132.0 if can_move else 92.0)
	_window.size = _window.custom_minimum_size
	_root.visible = true
	_set_menu_position(cursor_position, viewport_size)


func close_menu() -> void:
	queue_free()


func get_selected_object_id() -> String:
	return _selected_object_id


func get_title_text() -> String:
	return _title_text


func get_menu_position() -> Vector2:
	_ensure_ui()
	return _window.position


func _ensure_ui() -> void:
	if _root != null:
		return

	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.visible = false
	add_child(_root)

	_window = UIWindowScript.new("Object")
	_window.custom_minimum_size = Vector2(150.0, 92.0)
	_window.size = _window.custom_minimum_size
	_root.add_child(_window)

	var content: VBoxContainer = _window.get_content_container()
	_rotate_button = Button.new()
	_rotate_button.text = "Rotate"
	_rotate_button.custom_minimum_size = Vector2(120.0, 32.0)
	_rotate_button.pressed.connect(Callable(self, "_on_rotate_pressed"))
	content.add_child(_rotate_button)

	_move_button = Button.new()
	_move_button.text = "Move"
	_move_button.custom_minimum_size = Vector2(120.0, 32.0)
	_move_button.visible = false
	_move_button.pressed.connect(Callable(self, "_on_move_pressed"))
	content.add_child(_move_button)


func _set_menu_position(cursor_position: Vector2, viewport_size: Vector2) -> void:
	var menu_size: Vector2 = _window.custom_minimum_size
	var desired_position := cursor_position + CURSOR_OFFSET
	var max_position := viewport_size - menu_size - Vector2(VIEWPORT_PADDING, VIEWPORT_PADDING)
	max_position.x = maxf(VIEWPORT_PADDING, max_position.x)
	max_position.y = maxf(VIEWPORT_PADDING, max_position.y)
	_window.position = Vector2(
		clampf(desired_position.x, VIEWPORT_PADDING, max_position.x),
		clampf(desired_position.y, VIEWPORT_PADDING, max_position.y)
	)


func _on_rotate_pressed() -> void:
	if _selected_object_id != "":
		rotate_requested.emit(_selected_object_id)
	close_menu()


func _on_move_pressed() -> void:
	if _selected_object_id != "":
		move_requested.emit(_selected_object_id)
	close_menu()


func _object_title(object) -> String:
	if object == null:
		return "Object"
	if object.has_method("display_name"):
		return str(object.display_name())
	return str(ObjectUtilScript.value(object, "label", ObjectUtilScript.value(object, "id", "Object")))
