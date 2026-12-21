extends Node3D

const PLAYER_SCENE := preload("res://scenes/player.tscn")
const MOBILE_CONTROLS := preload("res://scripts/mobile_controls.gd")
const MARKET_CHALLENGE := preload("res://scripts/market_challenge.gd")
const WORLD_CLOCK := preload("res://scripts/world_clock.gd")
const NPC_SIMULATOR := preload("res://scripts/npc_schedule_simulator.gd")
const MISSION_SERVICE := preload("res://scripts/mission_progress_service.gd")
const DISTRICT_BUILDER := preload("res://scripts/asempa_district_blockout.gd")
const PROFILE_SETUP := preload("res://scripts/profile_setup_ui.gd")
const ROLE_DASHBOARD := preload("res://scripts/role_dashboard.gd")
const PROFILE_SERVICE := preload("res://scripts/player_profile_service.gd")
const CURRICULUM_UI := preload("res://scripts/curriculum_gameplay_ui.gd")
const GUIDE_NPC := preload("res://scripts/guide_npc.gd")
const GUIDE_UI := preload("res://scripts/guide_interaction_ui.gd")

func _ready() -> void:
    var district := DISTRICT_BUILDER.new()
    add_child(district)

    var player := PLAYER_SCENE.instantiate()
    add_child(player)
    player.global_position = Vector3(0.0, 1.2, 4.0)

    var controls := MOBILE_CONTROLS.new()
    add_child(controls)
    controls.movement_changed.connect(player.set_touch_move)
    controls.run_changed.connect(player.set_run)
    controls.jump_requested.connect(player.request_jump)
    controls.camera_dragged.connect(player.orbit_camera)

    var clock := WORLD_CLOCK.new()
    add_child(clock)
    var npc_simulator := NPC_SIMULATOR.new()
    add_child(npc_simulator)
    npc_simulator.bind_clock(clock)

    var mission_service := MISSION_SERVICE.new()
    add_child(mission_service)

    var profile_setup := PROFILE_SETUP.new()
    add_child(profile_setup)
    if not PROFILE_SERVICE.get_profile().is_empty():
        var dashboard := ROLE_DASHBOARD.new()
        add_child(dashboard)
    else:
        profile_setup.profile_created.connect(func():
            var dashboard := ROLE_DASHBOARD.new()
            add_child(dashboard)
        )

    var activity := MARKET_CHALLENGE.new()
    add_child(activity)

    var curriculum_ui := CURRICULUM_UI.new()
    add_child(curriculum_ui)
