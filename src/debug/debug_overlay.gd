class_name DebugOverlay
extends CanvasLayer

const UIWindowScript := preload("res://src/ui/ui_window.gd")

const WINDOW_CAMERA := "camera"
const WINDOW_MODE := "mode"
const WINDOW_WORLD := "world"
const WINDOW_CONTROLS := "controls"

var _root: Control
var _launcher: PanelContainer
var _buttons: Dictionary = {}
var _windows: Dictionary = {}
var _labels: Dictionary = {}
var _window_order := [
	WINDOW_CAMERA,
	WINDOW_MODE,
	WINDOW_WORLD,
	WINDOW_CONTROLS,
]


func _init() -> void:
	_ensure_ui()


func _ready() -> void:
	_ensure_ui()


func set_camera_text(text: String) -> void:
	_ensure_ui()
	_set_window_text(WINDOW_CAMERA, text)


func set_mode_text(text: String) -> void:
	_ensure_ui()
	_set_window_text(WINDOW_MODE, text)


func set_world_text(text: String) -> void:
	_ensure_ui()
	_set_window_text(WINDOW_WORLD, text)


func set_controls_text(text: String) -> void:
	_ensure_ui()
	_set_window_text(WINDOW_CONTROLS, text)


func set_hover_text(text: String) -> void:
	set_mode_text(text)


func set_footer_text(text: String) -> void:
	set_controls_text(text)


func set_overlay_visible(visible: bool) -> void:
	_ensure_ui()
	_root.visible = visible


func is_overlay_visible() -> bool:
	_ensure_ui()
	return _root.visible


func set_window_visible(window_id: String, visible: bool) -> void:
	_ensure_ui()
	if not _windows.has(window_id):
		return

	(_windows[window_id] as Control).visible = visible
	if _buttons.has(window_id):
		(_buttons[window_id] as Button).button_pressed = visible


func toggle_window(window_id: String) -> void:
	set_window_visible(window_id, not is_window_visible(window_id))


func is_window_visible(window_id: String) -> bool:
	_ensure_ui()
	if not _windows.has(window_id):
		return false

	return (_windows[window_id] as Control).visible


func get_window_text(window_id: String) -> String:
	_ensure_ui()
	if not _labels.has(window_id):
		return ""

	return (_labels[window_id] as Label).text


func _ensure_ui() -> void:
	if _root != null:
		return

	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.visible = false
	add_child(_root)

	_create_windows()
	_create_launcher()


func _create_launcher() -> void:
	_launcher = PanelContainer.new()
	_launcher.anchor_left = 0.0
	_launcher.anchor_top = 1.0
	_launcher.anchor_right = 0.0
	_launcher.anchor_bottom = 1.0
	_launcher.offset_left = 12.0
	_launcher.offset_top = -66.0
	_launcher.offset_right = 220.0
	_launcher.offset_bottom = -12.0
	_launcher.mouse_filter = Control.MOUSE_FILTER_STOP
	_launcher.modulate = Color(1.0, 1.0, 1.0, 0.96)
	_root.add_child(_launcher)

	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 4)
	margin.add_theme_constant_override("margin_top", 4)
	margin.add_theme_constant_override("margin_right", 4)
	margin.add_theme_constant_override("margin_bottom", 4)
	_launcher.add_child(margin)

	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 4)
	margin.add_child(row)

	for window_id in _window_order:
		var button := Button.new()
		button.text = _button_label(window_id)
		button.tooltip_text = _window_title(window_id)
		button.toggle_mode = true
		button.custom_minimum_size = Vector2(42.0, 42.0)
		button.pressed.connect(Callable(self, "_on_launcher_button_pressed").bind(window_id))
		row.add_child(button)
		_buttons[window_id] = button


func _create_windows() -> void:
	for window_id in _window_order:
		var slot := _window_slot(window_id)
		var window = UIWindowScript.new(_window_title(window_id))
		window.position = slot.position
		window.size = slot.size
		window.custom_minimum_size = slot.size
		window.visible = false
		_root.add_child(window)

		var label := _build_label()
		window.get_content_container().add_child(label)
		_set_mouse_filter_recursive(window, Control.MOUSE_FILTER_IGNORE)

		_windows[window_id] = window
		_labels[window_id] = label


func _build_label() -> Label:
	var label := Label.new()
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.add_theme_font_override("font", ThemeDB.fallback_font)
	label.add_theme_font_size_override("font_size", 11)
	return label


func _set_window_text(window_id: String, text: String) -> void:
	if not _labels.has(window_id):
		return

	(_labels[window_id] as Label).text = text


func _on_launcher_button_pressed(window_id: String) -> void:
	if not _buttons.has(window_id):
		return

	set_window_visible(window_id, (_buttons[window_id] as Button).button_pressed)


func _button_label(window_id: String) -> String:
	match window_id:
		WINDOW_CAMERA:
			return "CAM"
		WINDOW_MODE:
			return "MODE"
		WINDOW_WORLD:
			return "WRLD"
		WINDOW_CONTROLS:
			return "CTRL"
		_:
			return "VIEW"


func _window_title(window_id: String) -> String:
	match window_id:
		WINDOW_CAMERA:
			return "Camera"
		WINDOW_MODE:
			return "Mode"
		WINDOW_WORLD:
			return "World"
		WINDOW_CONTROLS:
			return "Controls"
		_:
			return "Debug"


func _window_slot(window_id: String) -> Rect2:
	match window_id:
		WINDOW_CAMERA:
			return Rect2(Vector2(12.0, 12.0), Vector2(452.0, 150.0))
		WINDOW_MODE:
			return Rect2(Vector2(476.0, 12.0), Vector2(452.0, 190.0))
		WINDOW_WORLD:
			return Rect2(Vector2(12.0, 214.0), Vector2(452.0, 150.0))
		WINDOW_CONTROLS:
			return Rect2(Vector2(476.0, 214.0), Vector2(452.0, 190.0))
		_:
			return Rect2(Vector2(12.0, 12.0), Vector2(320.0, 140.0))


func _set_mouse_filter_recursive(node: Node, mouse_filter: int) -> void:
	if node is Control:
		(node as Control).mouse_filter = mouse_filter

	for child in node.get_children():
		_set_mouse_filter_recursive(child, mouse_filter)
