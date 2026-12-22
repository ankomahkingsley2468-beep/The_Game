extends SceneTree

const CURRICULUM := preload("res://scripts/curriculum_catalog.gd")
const MISSION := preload("res://scripts/mission_progress_service.gd")

func _initialize() -> void:
    var failed := false
    var levels := CURRICULUM.load_levels()
    if levels.size() != 45:
        push_error("Expected 45 curriculum levels.")
        failed = true
    for level in levels:
        if str(level.get("prompt", "")).strip_edges().is_empty():
            push_error("A level has an empty prompt: " + str(level.get("id", "")))
            failed = true
        if str(level.get("hint", "")).strip_edges().is_empty():
            push_error("A level has no hint: " + str(level.get("id", "")))
            failed = true
        if str(level.get("explanation", "")).strip_edges().is_empty():
            push_error("A level has no explanation: " + str(level.get("id", "")))
            failed = true
    var mission = MISSION.new()
    mission.chapters = mission._load_chapters()
    if mission.chapters.size() != 7:
        push_error("Expected seven chapters.")
        failed = true
    for chapter in mission.chapters:
        if chapter.get("objectives", []).size() < 3:
            push_error("A chapter has too few objectives.")
            failed = true
        for objective in chapter.get("objectives", []):
            if str(objective.get("id", "")).is_empty() or str(objective.get("description", "")).is_empty():
                push_error("Story objective data is incomplete.")
                failed = true
    if failed:
        quit(1)
    else:
        print("Curriculum and story content quality checks passed.")
        quit(0)
