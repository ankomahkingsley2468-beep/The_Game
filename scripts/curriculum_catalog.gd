extends RefCounted
class_name CurriculumCatalog

const DATA_PATH := "res://data/curriculum/basic_4_to_6_levels.json"

static func load_levels() -> Array[Dictionary]:
    var file := FileAccess.open(DATA_PATH, FileAccess.READ)
    if file == null:
        push_error("Curriculum data is unavailable.")
        return []
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) != TYPE_DICTIONARY or int(parsed.get("schema_version", -1)) != 1:
        push_error("Curriculum schema is invalid.")
        return []
    var raw: Variant = parsed.get("levels", [])
    if typeof(raw) != TYPE_ARRAY or raw.size() != 45:
        push_error("The initial curriculum must contain 45 levels.")
        return []
    var result: Array[Dictionary] = []
    var seen := {}
    var counts := {"Basic 4": 0, "Basic 5": 0, "Basic 6": 0}
    for item in raw:
        if typeof(item) != TYPE_DICTIONARY:
            return []
        var level: Dictionary = item
        var level_id := str(level.get("id", ""))
        var grade := str(level.get("grade", ""))
        if level_id.is_empty() or seen.has(level_id) or not counts.has(grade):
            push_error("Curriculum IDs and grade labels must be valid and unique.")
            return []
        if not level.has("prompt") or not level.has("answer") or not level.has("explanation"):
            push_error("A curriculum level is missing required learning content.")
            return []
        seen[level_id] = true
        counts[grade] += 1
        result.append(level)
    for grade in counts:
        if counts[grade] != 15:
            push_error("Each initial grade must contain exactly 15 levels.")
            return []
    return result
