class_name MapMenu
extends CanvasLayer

signal save_requested(map_name: String)
signal load_requested(map_name: String)
signal new_requested
signal close_requested

const UIWindowScript := preload("res://src/ui/ui_window.gd")

var _root: Control
var _window
var _filename_edit: LineEdit
var _status_label: Label
var _save_button: Button
var _load_button: Button
var _new_button: Button
var _close_button: Button


func _init() -> void:
	_ensure_ui()


func _ready() -> void:
	_ensure_ui()


func open_menu() -> void:
	set_menu_visible(true)
	if _filename_edit != null:
		_filename_edit.grab_focus()


func close_menu() -> void:
	set_menu_visible(false)


func set_menu_visible(visible: bool) -> void:
	_ensure_ui()
	_root.visible = visible


func is_menu_visible() -> bool:
	_ensure_ui()
	return _root.visible


func set_map_name(map_name: String) -> void:
	_ensure_ui()
	_filename_edit.text = map_name


func get_map_name() -> String:
	_ensure_ui()
	return _filename_edit.text.strip_edges()


func set_status(text: String, is_error: bool = false) -> void:
	_ensure_ui()
	_status_label.text = text
	_status_label.add_theme_color_override(
		"font_color",
		Color(0.72, 0.12, 0.10) if is_error else Color(0.12, 0.32, 0.18)
	)


func _ensure_ui() -> void:
	if _root != null:
		return

	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.mouse_filter = Control.MOUSE_FILTER_STOP
	_root.visible = false
	add_child(_root)

	var scrim := ColorRect.new()
	scrim.set_anchors_preset(Control.PRESET_FULL_RECT)
	scrim.color = Color(0.0, 0.0, 0.0, 0.12)
	scrim.mouse_filter = Control.MOUSE_FILTER_STOP
	_root.add_child(scrim)

	_window = UIWindowScript.new("Map")
	_window.custom_minimum_size = Vector2(420.0, 210.0)
	_window.anchor_left = 0.5
	_window.anchor_top = 0.5
	_window.anchor_right = 0.5
	_window.anchor_bottom = 0.5
	_window.offset_left = -210.0
	_window.offset_top = -105.0
	_window.offset_right = 210.0
	_window.offset_bottom = 105.0
	_root.add_child(_window)

	var content: VBoxContainer = _window.get_content_container()
	var filename_label := Label.new()
	filename_label.text = "Filename"
	filename_label.add_theme_font_override("font", ThemeDB.fallback_font)
	filename_label.add_theme_font_size_override("font_size", 12)
	content.add_child(filename_label)

	_filename_edit = LineEdit.new()
	_filename_edit.placeholder_text = "my_map"
	_filename_edit.text_submitted.connect(Callable(self, "_on_filename_submitted"))
	content.add_child(_filename_edit)

	var button_row := HBoxContainer.new()
	button_row.add_theme_constant_override("separation", 8)
	content.add_child(button_row)

	_save_button = _build_button("Save")
	_save_button.pressed.connect(Callable(self, "_on_save_pressed"))
	button_row.add_child(_save_button)

	_load_button = _build_button("Load")
	_load_button.pressed.connect(Callable(self, "_on_load_pressed"))
	button_row.add_child(_load_button)

	_new_button = _build_button("New")
	_new_button.pressed.connect(Callable(self, "_on_new_pressed"))
	button_row.add_child(_new_button)

	_close_button = _build_button("Close")
	_close_button.pressed.connect(Callable(self, "_on_close_pressed"))
	button_row.add_child(_close_button)

	_status_label = Label.new()
	_status_label.text = "Enter a filename to save or load a user map."
	_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_status_label.add_theme_font_override("font", ThemeDB.fallback_font)
	_status_label.add_theme_font_size_override("font_size", 12)
	content.add_child(_status_label)


func _build_button(text: String) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(86.0, 32.0)
	return button


func _on_filename_submitted(_text: String) -> void:
	save_requested.emit(get_map_name())


func _on_save_pressed() -> void:
	save_requested.emit(get_map_name())


func _on_load_pressed() -> void:
	load_requested.emit(get_map_name())


func _on_new_pressed() -> void:
	new_requested.emit()


func _on_close_pressed() -> void:
	close_requested.emit()
