class_name UIWindow
extends PanelContainer

var _margin: MarginContainer
var _layout: VBoxContainer
var _title_label: Label
var _content: VBoxContainer


func _init(title: String = "Window") -> void:
	_ensure_ui()
	set_title(title)


func _ready() -> void:
	_ensure_ui()


func set_title(title: String) -> void:
	_ensure_ui()
	_title_label.text = title


func get_content_container() -> VBoxContainer:
	_ensure_ui()
	return _content


func _ensure_ui() -> void:
	if _layout != null:
		return

	mouse_filter = Control.MOUSE_FILTER_STOP
	modulate = Color(1.0, 1.0, 1.0, 0.96)

	_margin = MarginContainer.new()
	_margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	_margin.add_theme_constant_override("margin_left", 12)
	_margin.add_theme_constant_override("margin_top", 10)
	_margin.add_theme_constant_override("margin_right", 12)
	_margin.add_theme_constant_override("margin_bottom", 10)
	add_child(_margin)

	_layout = VBoxContainer.new()
	_layout.add_theme_constant_override("separation", 8)
	_margin.add_child(_layout)

	_title_label = Label.new()
	_title_label.text = "Window"
	_title_label.add_theme_font_override("font", ThemeDB.fallback_font)
	_title_label.add_theme_font_size_override("font_size", 16)
	_layout.add_child(_title_label)

	_content = VBoxContainer.new()
	_content.add_theme_constant_override("separation", 8)
	_layout.add_child(_content)
