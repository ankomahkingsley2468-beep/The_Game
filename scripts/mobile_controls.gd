extends CanvasLayer

signal movement_changed(direction: Vector2)
signal run_changed(is_running: bool)
signal jump_requested
signal camera_dragged(delta_pixels: Vector2)

var _held := {}
var _camera_touch_index := -1
var _last_camera_position := Vector2.ZERO

func _ready() -> void:
    _build_controls()

func _build_controls() -> void:
    var root := Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    root.mouse_filter = Control.MOUSE_FILTER_PASS
    add_child(root)

    var left_pad := VBoxContainer.new()
    left_pad.position = Vector2(24, 0)
    left_pad.anchor_top = 0.62
    left_pad.anchor_bottom = 0.62
    left_pad.add_theme_constant_override("separation", 8)
    root.add_child(left_pad)

    _add_hold_button(left_pad, "▲", "move_forward")
    var middle := HBoxContainer.new()
    middle.add_theme_constant_override("separation", 8)
    left_pad.add_child(middle)
    _add_hold_button(middle, "◀", "move_left")
    _add_hold_button(middle, "▼", "move_back")
    _add_hold_button(middle, "▶", "move_right")

    var right_pad := VBoxContainer.new()
    right_pad.anchor_left = 1.0
    right_pad.anchor_right = 1.0
    right_pad.anchor_top = 0.68
    right_pad.anchor_bottom = 0.68
    right_pad.offset_left = -126
    right_pad.offset_right = -20
    right_pad.add_theme_constant_override("separation", 8)
    root.add_child(right_pad)

    var jump_button := _make_button("JUMP")
    right_pad.add_child(jump_button)
    jump_button.pressed.connect(func(): jump_requested.emit())

    var run_button := _make_button("RUN")
    right_pad.add_child(run_button)
    run_button.button_down.connect(func(): run_changed.emit(true))
    run_button.button_up.connect(func(): run_changed.emit(false))

    var camera_area := Control.new()
    camera_area.anchor_left = 0.48
    camera_area.anchor_right = 0.98
    camera_area.anchor_top = 0.08
    camera_area.anchor_bottom = 0.62
    camera_area.mouse_filter = Control.MOUSE_FILTER_STOP
    root.add_child(camera_area)
    camera_area.gui_input.connect(_on_camera_input)

func _add_hold_button(parent: Container, label: String, action: String) -> void:
    var button := _make_button(label)
    parent.add_child(button)
    button.button_down.connect(func(): _set_held(action, true))
    button.button_up.connect(func(): _set_held(action, false))

func _make_button(label: String) -> Button:
    var button := Button.new()
    button.text = label
    button.custom_minimum_size = Vector2(58, 54)
    button.add_theme_font_size_override("font_size", 18)
    return button

func _set_held(action: String, is_held: bool) -> void:
    _held[action] = is_held
    var x := float(_held.get("move_right", false)) - float(_held.get("move_left", false))
    var y := float(_held.get("move_back", false)) - float(_held.get("move_forward", false))
    movement_changed.emit(Vector2(x, y).limit_length(1.0))

func _on_camera_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed:
            _camera_touch_index = event.index
            _last_camera_position = event.position
        elif event.index == _camera_touch_index:
            _camera_touch_index = -1
    elif event is InputEventScreenDrag and event.index == _camera_touch_index:
        camera_dragged.emit(event.relative)
    elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
        _camera_touch_index = 0 if event.pressed else -1
        _last_camera_position = event.position
    elif event is InputEventMouseMotion and _camera_touch_index == 0 and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
        camera_dragged.emit(event.relative)
