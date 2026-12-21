extends SceneTree

const PROFILE_SERVICE := preload("res://scripts/player_profile_service.gd")
const MISSION_SERVICE := preload("res://scripts/mission_progress_service.gd")
const NPC_CATALOG := preload("res://scripts/npc_catalog.gd")
const CURRICULUM := preload("res://scripts/curriculum_catalog.gd")

func _initialize() -> void:
    assert(PROFILE_SERVICE.create_profile("A", "student", "Basic 4") == ERR_INVALID_PARAMETER)
    assert(PROFILE_SERVICE.create_profile("Learner One", "unknown", "Basic 4") == ERR_INVALID_PARAMETER)
    assert(PROFILE_SERVICE.create_profile("Learner One", "student", "Basic 4") == OK)
    var profile := PROFILE_SERVICE.get_profile()
    assert(profile.get("display_name", "") == "Learner One")
    assert(profile.get("role", "") == "student")
    assert(profile.get("grade", "") == "Basic 4")
    assert(NPC_CATALOG.load_roster().size() == 30)
    assert(CURRICULUM.load_levels().size() == 45)
    var mission_service = MISSION_SERVICE.new()
    assert(mission_service._load_chapters().size() == 7)
    print("Profile and core content service tests passed.")
    quit()
