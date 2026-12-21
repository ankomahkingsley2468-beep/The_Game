extends SceneTree

const MISSION_SERVICE := preload("res://scripts/mission_progress_service.gd")

func _initialize() -> void:
    var service = MISSION_SERVICE.new()
    var chapters: Array[Dictionary] = service._load_chapters()
    assert(chapters.size() == 7, "The Asempa Community Project must contain seven chapters.")
    assert(chapters[0]["id"] == "ch01_new_day")
    assert(chapters[6]["id"] == "ch07_celebration")
    for chapter in chapters:
        assert(chapter.get("objectives", []).size() >= 3)
        assert(not str(chapter.get("npc", "")).is_empty())
    print("Seven-chapter story catalog tests passed.")
    quit()
