extends Node
class_name PlayerProfileService

const SAVE_SERVICE := preload("res://scripts/local_save_service.gd")
const ALLOWED_ROLES := ["student", "teacher", "family"]
const ALLOWED_GRADES := ["Basic 4", "Basic 5", "Basic 6"]

static func get_profile() -> Dictionary:
    var saved := SAVE_SERVICE.load_game()
    var profile: Variant = saved.get("profile", {})
    return profile if typeof(profile) == TYPE_DICTIONARY else {}

static func create_profile(display_name: String, role: String, grade: String) -> Error:
    var clean_name := display_name.strip_edges()
    if clean_name.length() < 2 or clean_name.length() > 24:
        return ERR_INVALID_PARAMETER
    if not ALLOWED_ROLES.has(role):
        return ERR_INVALID_PARAMETER
    if role == "student" and not ALLOWED_GRADES.has(grade):
        return ERR_INVALID_PARAMETER
    var saved := SAVE_SERVICE.load_game()
    saved["profile"] = {
        "display_name": clean_name,
        "role": role,
        "grade": grade if role == "student" else "",
        "created_at_unix": int(Time.get_unix_time_from_system())
    }
    return SAVE_SERVICE.save_game(saved)
