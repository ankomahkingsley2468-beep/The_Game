extends CanvasLayer

const PROFILE_SERVICE := preload("res://scripts/player_profile_service.gd")
const SAVE_SERVICE := preload("res://scripts/local_save_service.gd")

func _ready() -> void:
    var profile := PROFILE_SERVICE.get_profile()
    if profile.is_empty():
        return
    _build_dashboard(profile)

func _build_dashboard(profile: Dictionary) -> void:
    var panel := PanelContainer.new()
    panel.anchor_left = 1.0
    panel.anchor_right = 1.0
    panel.offset_left = -286
    panel.offset_right = -16
    panel.offset_top = 16
    panel.offset_bottom = 150
    add_child(panel)

    var column := VBoxContainer.new()
    panel.add_child(column)
    var heading := Label.new()
    heading.text = "Welcome, " + str(profile.get("display_name", "Learner"))
    heading.add_theme_font_size_override("font_size", 18)
    column.add_child(heading)

    var role := str(profile.get("role", "student")).capitalize()
    var grade := str(profile.get("grade", ""))
    var detail := Label.new()
    detail.text = role + (" · " + grade if not grade.is_empty() else " · Local profile")
    column.add_child(detail)

    var save_data := SAVE_SERVICE.load_game()
    var completed := bool(save_data.get("market_activity_complete", false))
    var progress := Label.new()
    progress.text = "Market activity: " + ("Complete" if completed else "Not completed")
    column.add_child(progress)

    var offline_note := Label.new()
    offline_note.text = "Your progress is stored on this device."
    offline_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    column.add_child(offline_note)

func refresh() -> void:
    for child in get_children():
        child.queue_free()
    _ready()
