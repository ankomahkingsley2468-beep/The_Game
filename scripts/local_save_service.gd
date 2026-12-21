extends Node
class_name LocalSaveService

const SAVE_PATH := "user://uma_save.json"
const TEMP_PATH := "user://uma_save.tmp"
const BACKUP_PATH := "user://uma_save.backup.json"
const SCHEMA_VERSION := 1

static func save_game(data: Dictionary) -> Error:
    var payload := data.duplicate(true)
    payload["schema_version"] = SCHEMA_VERSION
    var file := FileAccess.open(TEMP_PATH, FileAccess.WRITE)
    if file == null:
        return FileAccess.get_open_error()
    file.store_string(JSON.stringify(payload, "\t"))
    file.flush()
    file.close()

    var save_absolute := ProjectSettings.globalize_path(SAVE_PATH)
    var temp_absolute := ProjectSettings.globalize_path(TEMP_PATH)
    var backup_absolute := ProjectSettings.globalize_path(BACKUP_PATH)

    if FileAccess.file_exists(SAVE_PATH):
        var backup_error := DirAccess.copy_absolute(save_absolute, backup_absolute)
        if backup_error != OK:
            return backup_error

    if FileAccess.file_exists(SAVE_PATH):
        var remove_error := DirAccess.remove_absolute(save_absolute)
        if remove_error != OK:
            return remove_error

    return DirAccess.rename_absolute(temp_absolute, save_absolute)

static func load_game() -> Dictionary:
    var current := _read_json(SAVE_PATH)
    if not current.is_empty():
        return current
    return _read_json(BACKUP_PATH)

static func _read_json(path: String) -> Dictionary:
    if not FileAccess.file_exists(path):
        return {}
    var file := FileAccess.open(path, FileAccess.READ)
    if file == null:
        return {}
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) != TYPE_DICTIONARY:
        return {}
    if int(parsed.get("schema_version", -1)) != SCHEMA_VERSION:
        return {}
    return parsed
