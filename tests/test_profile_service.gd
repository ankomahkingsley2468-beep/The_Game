extends SceneTree

const PROFILE_SERVICE := preload("res://scripts/player_profile_service.gd")

func _initialize() -> void:
    assert(PROFILE_SERVICE.create_profile("A", "student", "Basic 4") == ERR_INVALID_PARAMETER)
    assert(PROFILE_SERVICE.create_profile("Learner One", "unknown", "Basic 4") == ERR_INVALID_PARAMETER)
    assert(PROFILE_SERVICE.create_profile("Learner One", "student", "Basic 4") == OK)
    var profile := PROFILE_SERVICE.get_profile()
    assert(profile.get("display_name", "") == "Learner One")
    assert(profile.get("role", "") == "student")
    assert(profile.get("grade", "") == "Basic 4")
    print("Local profile service tests passed.")
    quit()
