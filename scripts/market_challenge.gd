extends CanvasLayer

const VALIDATOR := preload("res://scripts/math_validator.gd")
const SAVE_SERVICE := preload("res://scripts/local_save_service.gd")

var _answer: LineEdit
var _feedback: Label
var _completed := false

func _ready() -> void:
    _build_panel()

func _build_panel() -> void:
    var panel := PanelContainer.new()
    panel.position = Vector2(18, 18)
    panel.custom_minimum_size = Vector2(300, 150)
    add_child(panel)

    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 6)
    panel.add_child(column)

    var heading := Label.new()
    heading.text = "MARKET MATHS"
    heading.add_theme_font_size_override("font_size", 20)
    column.add_child(heading)

    var question := Label.new()
    question.text = "A trader sells 3 mangoes at GH₵7 each. What is the total cost?"
    question.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(question)

    _answer = LineEdit.new()
    _answer.placeholder_text = "Enter your answer in GH₵"
    _answer.virtual_keyboard_type = LineEdit.KEYBOARD_TYPE_NUMBER
    column.add_child(_answer)

    var check_button := Button.new()
    check_button.text = "CHECK ANSWER"
    column.add_child(check_button)
    check_button.pressed.connect(_check_answer)

    _feedback = Label.new()
    _feedback.text = "Complete this activity to record your learning."
    _feedback.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(_feedback)

func _check_answer() -> void:
    if _completed:
        _feedback.text = "Activity complete. Your progress is saved on this device."
        return
    if VALIDATOR.check_integer_answer(_answer.text, VALIDATOR.market_total(7, 3)):
        _completed = true
        var progress := SAVE_SERVICE.load_game()
        progress["market_activity_complete"] = true
        progress["market_activity_answer"] = 21
        var save_error: Error = SAVE_SERVICE.save_game(progress)
        if save_error == OK:
            _feedback.text = "Correct! GH₵7 × 3 = GH₵21. Progress saved."
        else:
            _feedback.text = "Correct! GH₵7 × 3 = GH₵21. Save warning: " + error_string(save_error)
    else:
        _feedback.text = "Not quite. Multiply the price of one mango by 3, then try again."
