extends Node3D

const PLAYER_SCENE := preload("res://scenes/player.tscn")
const MOBILE_CONTROLS := preload("res://scripts/mobile_controls.gd")
const MARKET_CHALLENGE := preload("res://scripts/market_challenge.gd")

func _ready() -> void:
    var player := PLAYER_SCENE.instantiate()
    add_child(player)
    player.global_position = Vector3(0.0, 1.2, 4.0)

    var controls := MOBILE_CONTROLS.new()
    add_child(controls)
    controls.movement_changed.connect(player.set_touch_move)
    controls.run_changed.connect(player.set_run)
    controls.jump_requested.connect(player.request_jump)
    controls.camera_dragged.connect(player.orbit_camera)

    var activity := MARKET_CHALLENGE.new()
    add_child(activity)
