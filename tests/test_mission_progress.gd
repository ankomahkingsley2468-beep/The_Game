extends SceneTree

const MISSION_SERVICE := preload("res://scripts/mission_progress_service.gd")

func _initialize() -> void:
    var failed := false
    var service = MISSION_SERVICE.new()
    service.chapters = service._load_chapters()
    service.persist_to_disk = false

    if service.chapters.size() != 7:
        push_error("Expected seven story chapters.")
        failed = true
    if not service.is_chapter_unlocked("ch01_new_day"):
        push_error("The first chapter must be unlocked.")
        failed = true
    if service.is_chapter_unlocked("ch02_market_count"):
        push_error("The second chapter must remain locked initially.")
        failed = true

    if service.chapters.size() > 0:
        for objective in service.chapters[0].get("objectives", []):
            var result: Error = service.complete_objective("ch01_new_day", str(objective.get("id", "")))
            if result != OK:
                push_error("Completing a valid first-chapter objective failed: " + error_string(result))
                failed = true

    if not service.is_chapter_unlocked("ch02_market_count"):
        push_error("Completing all first-chapter objectives should unlock chapter two.")
        failed = true

    var unknown_result: Error = service.complete_objective("ch02_market_count", "unknown_objective")
    if unknown_result != ERR_DOES_NOT_EXIST:
        push_error("Unknown objectives must be rejected.")
        failed = true

    if failed:
        print("Mission progression tests failed.")
        quit(1)
    else:
        print("Mission progression and unlock tests passed.")
        quit(0)
