extends SceneTree

const NPC_CATALOG := preload("res://scripts/npc_catalog.gd")
const CURRICULUM_CATALOG := preload("res://scripts/curriculum_catalog.gd")

func _initialize() -> void:
    var npcs := NPC_CATALOG.load_roster()
    assert(npcs.size() == 30, "Expected all 30 canonical NPCs.")
    var npc_ids := {}
    for npc in npcs:
        assert(not npc_ids.has(npc["id"]), "NPC IDs must be unique.")
        npc_ids[npc["id"]] = true

    var levels := CURRICULUM_CATALOG.load_levels()
    assert(levels.size() == 45, "Expected 45 initial curriculum levels.")
    var grade_counts := {"Basic 4": 0, "Basic 5": 0, "Basic 6": 0}
    for level in levels:
        grade_counts[level["grade"]] += 1
    assert(grade_counts["Basic 4"] == 15)
    assert(grade_counts["Basic 5"] == 15)
    assert(grade_counts["Basic 6"] == 15)
    print("NPC roster and curriculum catalog tests passed.")
    quit()
