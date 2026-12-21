extends Node
class_name LocalSaveService

const SAVE_PATH := "user://uma_save.json"
const BACKUP_PATH := "user://uma_save.backup.json"
const SCHEMA_VERSION := 1

static func save_game(data: Dictionary) -> Error:
    var payload := data.duplicate(true)
    payload["schema_version"] = SCHEMA_VERSION
    var file := FileAccess.open(SAVE_PATH + ".tmp", FileAccess.WRITE)
    if file == null:
        return FileAccess.get_open_error()
    file.store_string(JSON.stringify(payload, "\t"))
    file.flush()
    file = null
    if FileAccess.file_exists(SAVE_PATH):
        var backup_error := DirAccess.copy_absolute(ProjectSettings.globalize_path(SAVE_PATH), ProjectSettings.globalize_path(BACKUP_PATH))
        if backup_error != OK:
            return backup_error
    return DirAccess.rename_absolute(ProjectSettings.globalize_path(SAVE_PATH + ".tmp"), ProjectSettings.globalize_path(SAVE_PATH))

static func load_game() -> Dictionary:
    var current := _read_json(SAVE_PATH)
    return current if not current.is_empty() else _read_json(BACKUP_PATH)

static func _read_json(path: String) -> Dictionary:
    if not FileAccess.file_exists(path):
        return {}
    var file := FileAccess.open(path, FileAccess.READ)
    if file == null:
        return {}
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    if typeof(parsed) != TYPE_DICTIONARY or int(parsed.get("schema_version", -1)) != SCHEMA_VERSION:
        return {}
    return parsed
