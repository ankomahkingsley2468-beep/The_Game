extends Node3D
class_name GuideNpc

signal nearby_changed(is_nearby: bool)
signal talked_to

@export var interaction_distance := 3.2
var player: Node3D
var _was_nearby := false

func _ready() -> void:
    _build_character()

func configure_player(target: Node3D) -> void:
    player = target

func _process(_delta: float) -> void:
    if not is_instance_valid(player):
        return
    var is_nearby := global_position.distance_to(player.global_position) <= interaction_distance
    if is_nearby != _was_nearby:
        _was_nearby = is_nearby
        nearby_changed.emit(is_nearby)

func interact() -> void:
    if _was_nearby:
        talked_to.emit()

func _build_character() -> void:
    var body := MeshInstance3D.new()
    body.position = Vector3(0, 0.9, 0)
    var body_mesh := CapsuleMesh.new()
    body_mesh.radius = 0.36
    body_mesh.height = 1.8
    body.mesh = body_mesh
    var body_material := StandardMaterial3D.new()
    body_material.albedo_color = Color(0.35, 0.48, 0.72)
    body.material_override = body_material
    add_child(body)

    var head := MeshInstance3D.new()
    head.position = Vector3(0, 2.05, 0)
    var head_mesh := SphereMesh.new()
    head_mesh.radius = 0.28
    head_mesh.height = 0.56
    head.mesh = head_mesh
    var head_material := StandardMaterial3D.new()
    head_material.albedo_color = Color(0.48, 0.32, 0.23)
    head.material_override = head_material
    add_child(head)

    var name_tag := Label3D.new()
    name_tag.text = "Ama Serwaa · Community Guide"
    name_tag.position = Vector3(0, 2.65, 0)
    name_tag.font_size = 28
    name_tag.outline_size = 8
    add_child(name_tag)
