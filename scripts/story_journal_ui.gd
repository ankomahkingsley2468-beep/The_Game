extends CanvasLayer

const MISSION_SERVICE := preload("res://scripts/mission_progress_service.gd")

var _service: Node
var _panel: PanelContainer
var _list: VBoxContainer

func configure(service: Node) -> void:
    _service = service

func _ready() -> void:
    if not is_instance_valid(_service):
        _service = MISSION_SERVICE.new()
        add_child(_service)
    _service.chapters = _service._load_chapters()
    var open := Button.new()
    open.text = "STORY JOURNAL"
    open.position = Vector2(18, 130)
    open.custom_minimum_size = Vector2(150, 44)
    add_child(open)
    _panel = PanelContainer.new()
    _panel.position = Vector2(18, 182)
    _panel.custom_minimum_size = Vector2(360, 400)
    _panel.visible = false
    add_child(_panel)
    open.pressed.connect(_toggle)
    var column := VBoxContainer.new()
    _panel.add_child(column)
    var heading := Label.new()
    heading.text = "THE ASEMBA COMMUNITY PROJECT"
    heading.add_theme_font_size_override("font_size", 17)
    column.add_child(heading)
    var scroll := ScrollContainer.new()
    scroll.custom_minimum_size = Vector2(340, 330)
    column.add_child(scroll)
    _list = VBoxContainer.new()
    scroll.add_child(_list)
    _refresh()

func _toggle() -> void:
    _panel.visible = not _panel.visible
    if _panel.visible:
        _refresh()

func _refresh() -> void:
    for child in _list.get_children():
        child.queue_free()
    for chapter in _service.get_chapters():
        var chapter_id := str(chapter.get("id", ""))
        var unlocked: bool = _service.is_chapter_unlocked(chapter_id)
        var complete: bool = _service.progress.get("completed_chapters", []).has(chapter_id)
        var title := Label.new()
        title.text = ("✓ " if complete else ("▶ " if unlocked else "🔒 ")) + str(chapter.get("title", "Chapter"))
        title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
        _list.add_child(title)
        if unlocked:
            for objective in chapter.get("objectives", []):
                var objective_id := str(objective.get("id", ""))
                var line := Label.new()
                line.text = ("✓ " if _service.is_objective_complete(chapter_id, objective_id) else "• ") + str(objective.get("description", objective_id))
                line.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
                _list.add_child(line)

func refresh() -> void:
    _refresh()
