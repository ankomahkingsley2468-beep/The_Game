extends Node
class_name MissionProgressService

const STORY_PATH := "res://data/story/asempa_community_project.json"
const SAVE_SERVICE := preload("res://scripts/local_save_service.gd")

var chapters: Array[Dictionary] = []
var progress := _empty_progress()
var persist_to_disk := true

func _ready() -> void:
    chapters = _load_chapters()
    var saved := SAVE_SERVICE.load_game()
    var stored: Variant = saved.get("story_progress", {})
    if typeof(stored) == TYPE_DICTIONARY and int(stored.get("schema_version", -1)) == 1:
        if typeof(stored.get("completed_objectives", {})) == TYPE_DICTIONARY and typeof(stored.get("choices", {})) == TYPE_DICTIONARY and typeof(stored.get("completed_chapters", [])) == TYPE_ARRAY:
            progress = stored

static func _empty_progress() -> Dictionary:
    return {"schema_version": 1, "completed_objectives": {}, "choices": {}, "completed_chapters": []}

func _load_chapters() -> Array[Dictionary]:
    var file := FileAccess.open(STORY_PATH, FileAccess.READ)
    if file == null:
        push_error("Story chapter data is unavailable.")
        return []
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) != TYPE_DICTIONARY or int(parsed.get("schema_version", -1)) != 1:
        return []
    var raw: Variant = parsed.get("chapters", [])
    if typeof(raw) != TYPE_ARRAY or raw.size() != 7:
        push_error("The Asempa story must contain seven chapters.")
        return []
    var result: Array[Dictionary] = []
    for chapter in raw:
        if typeof(chapter) != TYPE_DICTIONARY:
            return []
        result.append(chapter)
    return result

func get_chapters() -> Array[Dictionary]:
    return chapters.duplicate(true)

func is_chapter_unlocked(chapter_id: String) -> bool:
    var index := _chapter_index(chapter_id)
    if index < 0:
        return false
    if index == 0:
        return true
    var previous_id := str(chapters[index - 1].get("id", ""))
    return progress["completed_chapters"].has(previous_id)

func is_objective_complete(chapter_id: String, objective_id: String) -> bool:
    var key := chapter_id + ":" + objective_id
    return bool(progress["completed_objectives"].get(key, false))

func complete_objective(chapter_id: String, objective_id: String) -> Error:
    var chapter := _find_chapter(chapter_id)
    if chapter.is_empty():
        return ERR_DOES_NOT_EXIST
    if not is_chapter_unlocked(chapter_id):
        return ERR_UNAUTHORIZED
    var found := false
    for objective in chapter.get("objectives", []):
        if _objective_id(objective) == objective_id:
            found = true
            break
    if not found:
        return ERR_DOES_NOT_EXIST
    progress["completed_objectives"][chapter_id + ":" + objective_id] = true
    _refresh_chapter_completion(chapter)
    return _save_progress()

func record_choice(chapter_id: String, choice_id: String) -> Error:
    if not is_chapter_unlocked(chapter_id) or choice_id.strip_edges().is_empty():
        return ERR_INVALID_PARAMETER
    progress["choices"][chapter_id] = choice_id
    return _save_progress()

func _refresh_chapter_completion(chapter: Dictionary) -> void:
    var chapter_id := str(chapter.get("id", ""))
    for objective in chapter.get("objectives", []):
        if not is_objective_complete(chapter_id, _objective_id(objective)):
            return
    if not progress["completed_chapters"].has(chapter_id):
        progress["completed_chapters"].append(chapter_id)

func _objective_id(objective: Variant) -> String:
    if typeof(objective) == TYPE_DICTIONARY:
        return str(objective.get("id", ""))
    if typeof(objective) == TYPE_ARRAY and objective.size() >= 1:
        return str(objective[0])
    return ""

func _chapter_index(chapter_id: String) -> int:
    for index in range(chapters.size()):
        if str(chapters[index].get("id", "")) == chapter_id:
            return index
    return -1

func _find_chapter(chapter_id: String) -> Dictionary:
    var index := _chapter_index(chapter_id)
    return chapters[index] if index >= 0 else {}

func _save_progress() -> Error:
    if not persist_to_disk:
        return OK
    var save_data := SAVE_SERVICE.load_game()
    save_data["story_progress"] = progress.duplicate(true)
    return SAVE_SERVICE.save_game(save_data)
