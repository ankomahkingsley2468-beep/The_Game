extends Node
class_name MissionProgressService

const STORY_PATH := "res://data/story/asempa_community_project.json"
const SAVE_SERVICE := preload("res://scripts/local_save_service.gd")

var chapters: Array[Dictionary] = []
var progress := {"schema_version": 1, "completed_objectives": {}, "choices": {}, "completed_chapters": []}

func _ready() -> void:
    chapters = _load_chapters()
    var saved := SAVE_SERVICE.load_game()
    if saved.has("story_progress") and typeof(saved["story_progress"]) == TYPE_DICTIONARY:
        progress = saved["story_progress"]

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

func is_objective_complete(chapter_id: String, objective_id: String) -> bool:
    var key := chapter_id + ":" + objective_id
    return bool(progress["completed_objectives"].get(key, false))

func complete_objective(chapter_id: String, objective_id: String) -> Error:
    var chapter := _find_chapter(chapter_id)
    if chapter.is_empty():
        return ERR_DOES_NOT_EXIST
    var found := false
    for objective in chapter.get("objectives", []):
        if str(objective.get("id", "")) == objective_id:
            found = true
            break
    if not found:
        return ERR_DOES_NOT_EXIST
    progress["completed_objectives"][chapter_id + ":" + objective_id] = true
    _refresh_chapter_completion(chapter)
    return _save_progress()

func record_choice(chapter_id: String, choice_id: String) -> Error:
    if _find_chapter(chapter_id).is_empty():
        return ERR_DOES_NOT_EXIST
    progress["choices"][chapter_id] = choice_id
    return _save_progress()

func _refresh_chapter_completion(chapter: Dictionary) -> void:
    var chapter_id := str(chapter.get("id", ""))
    for objective in chapter.get("objectives", []):
        if not is_objective_complete(chapter_id, str(objective.get("id", ""))):
            return
    if not progress["completed_chapters"].has(chapter_id):
        progress["completed_chapters"].append(chapter_id)

func _find_chapter(chapter_id: String) -> Dictionary:
    for chapter in chapters:
        if str(chapter.get("id", "")) == chapter_id:
            return chapter
    return {}

func _save_progress() -> Error:
    var save_data := SAVE_SERVICE.load_game()
    save_data["story_progress"] = progress.duplicate(true)
    return SAVE_SERVICE.save_game(save_data)
