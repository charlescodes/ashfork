class_name InteractionPromptOverlay
extends CanvasLayer

var _root: Control
var _panel: PanelContainer
var _label: Label


func _init() -> void:
	_ensure_ui()


func _ready() -> void:
	_ensure_ui()


func show_prompt(text: String, is_error: bool = false) -> void:
	_ensure_ui()
	_label.text = text
	_label.add_theme_color_override("font_color", Color(0.72, 0.12, 0.10) if is_error else Color(0.12, 0.12, 0.10))
	_root.visible = true


func hide_prompt() -> void:
	_ensure_ui()
	_root.visible = false


func is_prompt_visible() -> bool:
	_ensure_ui()
	return _root.visible


func get_prompt_text() -> String:
	_ensure_ui()
	return _label.text


func _ensure_ui() -> void:
	if _root != null:
		return

	_root = Control.new()
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_root.visible = false
	add_child(_root)

	_panel = PanelContainer.new()
	_panel.anchor_left = 1.0
	_panel.anchor_top = 1.0
	_panel.anchor_right = 1.0
	_panel.anchor_bottom = 1.0
	_panel.offset_left = -260.0
	_panel.offset_top = -70.0
	_panel.offset_right = -12.0
	_panel.offset_bottom = -20.0
	_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_panel.modulate = Color(1.0, 1.0, 1.0, 0.94)
	_root.add_child(_panel)

	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 12)
	margin.add_theme_constant_override("margin_top", 8)
	margin.add_theme_constant_override("margin_right", 12)
	margin.add_theme_constant_override("margin_bottom", 8)
	_panel.add_child(margin)

	_label = Label.new()
	_label.text = ""
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_label.add_theme_font_override("font", ThemeDB.fallback_font)
	_label.add_theme_font_size_override("font_size", 14)
	margin.add_child(_label)
