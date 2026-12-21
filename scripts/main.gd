extends Node3D

const PLAYER_SCENE := preload("res://scenes/player.tscn")

func _ready() -> void:
    var player := PLAYER_SCENE.instantiate()
    add_child(player)
    player.global_position = Vector3(0.0, 1.2, 4.0)
