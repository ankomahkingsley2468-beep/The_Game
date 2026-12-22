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
const SAVE_SERVICE := preload("res://scripts/local_save_service.gd")
const NPC_PRESENTER := preload("res://scripts/npc_world_presenter.gd")
const STORY_JOURNAL := preload("res://scripts/story_journal_ui.gd")

var _world_clock: Node
var _mission_service: Node
var _player: CharacterBody3D

func _ready() -> void:
    var district := DISTRICT_BUILDER.new()
    add_child(district)

    var player := PLAYER_SCENE.instantiate()
    add_child(player)
    _player = player
    var saved_player: Variant = saved_session.get("player", {})
    if typeof(saved_player) == TYPE_DICTIONARY and saved_player.has("position"):
        var saved_position: Variant = saved_player.get("position")
        if typeof(saved_position) == TYPE_ARRAY and saved_position.size() == 3:
            player.global_position = Vector3(float(saved_position[0]), float(saved_position[1]), float(saved_position[2]))
        else:
            player.global_position = Vector3(0.0, 1.2, 4.0)
        var saved_rotation: Variant = saved_player.get("rotation_y", 0.0)
        player.rotation.y = float(saved_rotation)
    else:
        player.global_position = Vector3(0.0, 1.2, 4.0)

    var controls := MOBILE_CONTROLS.new()
    add_child(controls)
    controls.movement_changed.connect(player.set_touch_move)
    controls.run_changed.connect(player.set_run)
    controls.jump_requested.connect(player.request_jump)
    controls.camera_dragged.connect(player.orbit_camera)

    var clock := WORLD_CLOCK.new()
    add_child(clock)
    _world_clock = clock
    var saved_session := SAVE_SERVICE.load_game()
    if typeof(saved_session.get("world_clock", {})) == TYPE_DICTIONARY:
        clock.load_save_data(saved_session.get("world_clock", {}))
    var autosave := Timer.new()
    autosave.wait_time = 60.0
    autosave.autostart = true
    add_child(autosave)
    autosave.timeout.connect(_save_session)

    var npc_simulator := NPC_SIMULATOR.new()
    add_child(npc_simulator)
    npc_simulator.bind_clock(clock)
    var npc_presenter := NPC_PRESENTER.new()
    add_child(npc_presenter)
    npc_presenter.bind_simulator(npc_simulator)

    _mission_service = MISSION_SERVICE.new()
    add_child(_mission_service)

    var guide := GUIDE_NPC.new()
    guide.name = "AmaSerwaa"
    guide.position = Vector3(0, 0, 16)
    add_child(guide)
    guide.configure_player(player)

    var guide_ui := GUIDE_UI.new()
    add_child(guide_ui)
    guide.nearby_changed.connect(guide_ui.set_nearby)
    guide_ui.guide_interacted.connect(_on_guide_interacted)

    var profile_setup := PROFILE_SETUP.new()
    add_child(profile_setup)
    if not PROFILE_SERVICE.get_profile().is_empty():
        _add_role_dashboard()
    else:
        profile_setup.profile_created.connect(_add_role_dashboard)

    var activity := MARKET_CHALLENGE.new()
    add_child(activity)
    var story_journal := STORY_JOURNAL.new()
    add_child(story_journal)
    story_journal.configure(_mission_service)

func _on_guide_interacted() -> void:
    var result: Error = _mission_service.complete_objective("ch01_new_day", "meet_guide")
    var message := "Ama: Welcome to Asempa! Let's explore the community and learn how maths helps people every day."
    if result == OK:
        message += " Your first story objective is complete."
    elif result == ERR_UNAUTHORIZED:
        message += " You can return to this task after the earlier story goals."
    elif result == ERR_DOES_NOT_EXIST:
        message += " Your story journal is ready for the next activity."
    _show_guide_message(message)
    for child in get_children():
        if child.has_method("refresh"):
            child.refresh()

func _show_guide_message(message: String) -> void:
    for child in get_children():
        if child is CanvasLayer and child.has_method("show_message"):
            child.show_message(message)
            return

func _add_role_dashboard() -> void:
    var dashboard := ROLE_DASHBOARD.new()
    add_child(dashboard)
    var curriculum_ui := CURRICULUM_UI.new()
    add_child(curriculum_ui)

func _notification(what: int) -> void:
    if what == NOTIFICATION_APPLICATION_PAUSED or what == NOTIFICATION_WM_CLOSE_REQUEST:
        _save_session()

func _save_session() -> void:
    if not is_instance_valid(_world_clock):
        return
    var save_data := SAVE_SERVICE.load_game()
    save_data["world_clock"] = _world_clock.to_save_data()
    if is_instance_valid(_player):
        save_data["player"] = {
            "position": [_player.global_position.x, _player.global_position.y, _player.global_position.z],
            "rotation_y": _player.rotation.y
        }
    SAVE_SERVICE.save_game(save_data)
