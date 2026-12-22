extends CanvasLayer

signal profile_created

const PROFILE_SERVICE := preload("res://scripts/player_profile_service.gd")

var _name_input: LineEdit
var _role_select: OptionButton
var _grade_select: OptionButton
var _status: Label

func _ready() -> void:
    if not PROFILE_SERVICE.get_profile().is_empty():
        return
    _build_form()

func _build_form() -> void:
    var shade := ColorRect.new()
    shade.color = Color(0.02, 0.04, 0.07, 0.78)
    shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(shade)

    var panel := PanelContainer.new()
    panel.anchor_left = 0.5
    panel.anchor_top = 0.5
    panel.anchor_right = 0.5
    panel.anchor_bottom = 0.5
    panel.offset_left = -190
    panel.offset_top = -170
    panel.offset_right = 190
    panel.offset_bottom = 170
    add_child(panel)

    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 8)
    panel.add_child(column)

    var title := Label.new()
    title.text = "WELCOME TO ASEMPA"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 22)
    column.add_child(title)

    var privacy := Label.new()
    privacy.text = "Create a local game profile. No details are sent online."
    privacy.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(privacy)

    _name_input = LineEdit.new()
    _name_input.placeholder_text = "Choose a display name"
    column.add_child(_name_input)

    _role_select = OptionButton.new()
    _role_select.add_item("Student", 0)
    _role_select.add_item("Teacher", 1)
    _role_select.add_item("Family", 2)
    column.add_child(_role_select)
    _role_select.item_selected.connect(_on_role_changed)

    _grade_select = OptionButton.new()
    _grade_select.add_item("Basic 4", 0)
    _grade_select.add_item("Basic 5", 1)
    _grade_select.add_item("Basic 6", 2)
    column.add_child(_grade_select)

    var create_button := Button.new()
    create_button.text = "CREATE PROFILE"
    column.add_child(create_button)
    create_button.pressed.connect(_create_profile)

    _status = Label.new()
    _status.text = "You can use a nickname."
    column.add_child(_status)

func _on_role_changed(index: int) -> void:
    _grade_select.visible = index == 0

func _create_profile() -> void:
    var roles: Array[String] = ["student", "teacher", "family"]
    var grades: Array[String] = ["Basic 4", "Basic 5", "Basic 6"]
    var role: String = roles[_role_select.selected]
    var grade: String = grades[_grade_select.selected]
    var result: Error = PROFILE_SERVICE.create_profile(_name_input.text, role, grade)
    if result == OK:
        profile_created.emit()
        queue_free()
    else:
        _status.text = "Please enter a display name with 2–24 characters."
