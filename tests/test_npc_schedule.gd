extends SceneTree

const NPC_SCHEDULE := preload("res://scripts/npc_schedule_simulator.gd")

func _initialize() -> void:
    assert(NPC_SCHEDULE.location_at("07:00 home; 08:00 Welcome Square; 12:00 market walk; 16:00 Square; 18:00 home", 7 * 60) == "home")
    assert(NPC_SCHEDULE.location_at("07:00 home; 08:00 Welcome Square; 12:00 market walk; 16:00 Square; 18:00 home", 12 * 60) == "market walk")
    assert(NPC_SCHEDULE.location_at("07:00 home; 08:00 Welcome Square; 12:00 market walk; 16:00 Square; 18:00 home", 17 * 60) == "Square")
    print("NPC schedule simulation tests passed.")
    quit()
