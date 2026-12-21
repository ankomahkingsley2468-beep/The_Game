extends Node
class_name NpcCatalog

const ROSTER_PATH := "res://data/npcs/asempa_npc_roster.json"

static func load_roster() -> Array[Dictionary]:
    if not FileAccess.file_exists(ROSTER_PATH):
        push_error("Canonical NPC roster is missing.")
        return []
    var file := FileAccess.open(ROSTER_PATH, FileAccess.READ)
    if file == null:
        push_error("Unable to open canonical NPC roster.")
        return []
    var parsed: Variant = JSON.parse_string(file.get_as_text())
    file.close()
    if typeof(parsed) != TYPE_DICTIONARY or int(parsed.get("schema_version", -1)) != 1:
        push_error("NPC roster schema is invalid.")
        return []
    var raw: Variant = parsed.get("npcs", [])
    if typeof(raw) != TYPE_ARRAY or raw.size() != 30:
        push_error("NPC roster must contain exactly 30 canonical characters.")
        return []
    var result: Array[Dictionary] = []
    var seen := {}
    for item in raw:
        if typeof(item) != TYPE_DICTIONARY:
            return []
        var npc: Dictionary = item
        var npc_id := str(npc.get("id", ""))
        if npc_id.is_empty() or seen.has(npc_id):
            push_error("NPC IDs must be present and unique.")
            return []
        seen[npc_id] = true
        result.append(npc)
    return result
