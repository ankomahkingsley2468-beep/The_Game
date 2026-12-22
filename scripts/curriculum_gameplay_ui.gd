extends CanvasLayer

const CURRICULUM := preload("res://scripts/curriculum_catalog.gd")
const VALIDATOR := preload("res://scripts/math_validator.gd")
const PROFILE_SERVICE := preload("res://scripts/player_profile_service.gd")
const SAVE_SERVICE := preload("res://scripts/local_save_service.gd")

var _levels: Array[Dictionary] = []
var _index := 0
var _completed: Array = []
var _panel: PanelContainer
var _topic: Label
var _question: Label
var _answer: LineEdit
var _feedback: Label
var _hint: Label
var _next_button: Button

func _ready() -> void:
    var save_data := SAVE_SERVICE.load_game()
    var raw_completed: Variant = save_data.get("completed_level_ids", [])
    if typeof(raw_completed) == TYPE_ARRAY:
        _completed = raw_completed
    var profile := PROFILE_SERVICE.get_profile()
    var grade := str(profile.get("grade", "Basic 4"))
    for level in CURRICULUM.load_levels():
        if str(level.get("grade", "")) == grade:
            _levels.append(level)
    _build_ui()
    _show_next_incomplete()

func _build_ui() -> void:
    var open_button := Button.new()
    open_button.text = "LESSONS"
    open_button.position = Vector2(18, 184)
    open_button.custom_minimum_size = Vector2(120, 48)
    add_child(open_button)

    _panel = PanelContainer.new()
    _panel.position = Vector2(18, 240)
    _panel.custom_minimum_size = Vector2(340, 250)
    _panel.visible = false
    add_child(_panel)
    open_button.pressed.connect(func(): _panel.visible = not _panel.visible)

    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 6)
    _panel.add_child(column)

    _topic = Label.new()
    _topic.add_theme_font_size_override("font_size", 18)
    column.add_child(_topic)

    _question = Label.new()
    _question.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(_question)

    _answer = LineEdit.new()
    _answer.placeholder_text = "Enter a whole-number answer"
    _answer.virtual_keyboard_type = LineEdit.KEYBOARD_TYPE_NUMBER
    column.add_child(_answer)

    var check_button := Button.new()
    check_button.text = "CHECK"
    column.add_child(check_button)
    check_button.pressed.connect(_check_answer)
    _answer.text_submitted.connect(func(_value: String): _check_answer())

    _hint = Label.new()
    _hint.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(_hint)

    _feedback = Label.new()
    _feedback.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(_feedback)

    _next_button = Button.new()
    _next_button.text = "NEXT LESSON"
    _next_button.visible = false
    column.add_child(_next_button)
    _next_button.pressed.connect(_show_next_incomplete)

func _show_next_incomplete() -> void:
    _next_button.visible = false
    _feedback.text = ""
    _answer.text = ""
    while _index < _levels.size() and _completed.has(str(_levels[_index].get("id", ""))):
        _index += 1
    if _index >= _levels.size():
        _topic.text = "GRADE COMPLETE"
        _question.text = "You have completed all 15 lessons in this grade."
        _hint.text = "Your progress is saved on this device."
        _answer.visible = false
        return
    var level := _levels[_index]
    _topic.text = str(level.get("topic", "Maths")) + " · " + str(level.get("level", _index + 1)) + "/15"
    _question.text = str(level.get("prompt", ""))
    _hint.text = "Hint: " + str(level.get("hint", ""))

func _check_answer() -> void:
    if _index >= _levels.size():
        return
    var level := _levels[_index]
    var expected := int(level.get("answer", 0))
    if VALIDATOR.check_integer_answer(_answer.text, expected):
        var level_id := str(level.get("id", ""))
        if not _completed.has(level_id):
            _completed.append(level_id)
        var save_data := SAVE_SERVICE.load_game()
        save_data["completed_level_ids"] = _completed
        var save_error: Error = SAVE_SERVICE.save_game(save_data)
        _feedback.text = "Correct! " + str(level.get("explanation", "")) + (" Progress saved." if save_error == OK else " Save warning: " + error_string(save_error))
        _next_button.visible = true
    else:
        _feedback.text = "Try again. " + str(level.get("hint", "Check the numbers in the story."))

