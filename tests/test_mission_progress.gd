extends SceneTree

const MISSION_SERVICE := preload("res://scripts/mission_progress_service.gd")

func _initialize() -> void:
    var service = MISSION_SERVICE.new()
    service.chapters = service._load_chapters()
    service.persist_to_disk = false
    assert(service.chapters.size() == 7)
    assert(service.is_chapter_unlocked("ch01_new_day"))
    assert(not service.is_chapter_unlocked("ch02_market_count"))
    for objective in service.chapters[0]["objectives"]:
        assert(service.complete_objective("ch01_new_day", str(objective["id"])) == OK)
    assert(service.is_chapter_unlocked("ch02_market_count"))
    assert(service.complete_objective("ch02_market_count", "unknown_objective") == ERR_DOES_NOT_EXIST)
    print("Mission progression and unlock tests passed.")
    quit()
