extends CanvasLayer

signal guide_interacted

var _button: Button
var _message: Label

func _ready() -> void:
    name = "GuideInteractionUI"
    _button = Button.new()
    _button.text = "TALK TO AMA"
    _button.anchor_left = 0.5
    _button.anchor_right = 0.5
    _button.anchor_top = 1.0
    _button.anchor_bottom = 1.0
    _button.offset_left = -100
    _button.offset_right = 100
    _button.offset_top = -92
    _button.offset_bottom = -42
    _button.visible = false
    add_child(_button)
    _button.pressed.connect(func(): guide_interacted.emit())

    _message = Label.new()
    _message.position = Vector2(18, 510)
    _message.custom_minimum_size = Vector2(420, 70)
    _message.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    add_child(_message)

func set_nearby(is_nearby: bool) -> void:
    _button.visible = is_nearby

func show_message(value: String) -> void:
    _message.text = value
