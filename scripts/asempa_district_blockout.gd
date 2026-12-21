extends Node3D
class_name AsempaDistrictBlockout

const BUILDING_COLOR := Color(0.72, 0.67, 0.55)
const SCHOOL_COLOR := Color(0.76, 0.79, 0.86)
const MARKET_COLOR := Color(0.78, 0.48, 0.28)
const COMMUNITY_COLOR := Color(0.48, 0.68, 0.52)

func _ready() -> void:
    _build_roads()
    _add_building("Asempa Basic School", Vector3(-24, 3, -18), Vector3(18, 6, 12), SCHOOL_COLOR)
    _add_building("Central Market", Vector3(18, 2.5, -18), Vector3(20, 5, 14), MARKET_COLOR)
    _add_building("Welcome Square", Vector3(0, 0.5, 16), Vector3(14, 1, 10), COMMUNITY_COLOR, false)
    _add_building("Community Help Centre", Vector3(-26, 2.5, 20), Vector3(12, 5, 10), COMMUNITY_COLOR)
    _add_building("Builders' Yard", Vector3(30, 2.5, 20), Vector3(14, 5, 12), BUILDING_COLOR)
    _add_building("Sports Park", Vector3(0, 0.2, -48), Vector3(32, 0.4, 22), Color(0.24, 0.48, 0.29), false)
    _add_building("Greenfield Farm", Vector3(-48, 0.2, -42), Vector3(24, 0.4, 20), Color(0.42, 0.56, 0.30), false)
    _add_building("Transport Junction", Vector3(48, 0.3, -2), Vector3(18, 0.6, 12), Color(0.48, 0.48, 0.48), false)
    _add_building("Residential Crescent", Vector3(-48, 2, 36), Vector3(18, 4, 12), BUILDING_COLOR)
    _add_tree(Vector3(-8, 0, 28))
    _add_tree(Vector3(8, 0, 28))
    _add_tree(Vector3(-58, 0, 8))
    _add_tree(Vector3(58, 0, 30))

func _build_roads() -> void:
    _add_flat_block("Main Road", Vector3(0, 0.02, 0), Vector3(9, 0.04, 150), Color(0.25, 0.27, 0.29))
    _add_flat_block("Market Road", Vector3(0, 0.03, -18), Vector3(130, 0.05, 8), Color(0.25, 0.27, 0.29))
    _add_flat_block("South Road", Vector3(0, 0.025, 30), Vector3(130, 0.05, 7), Color(0.25, 0.27, 0.29))

func _add_building(label: String, position: Vector3, size: Vector3, color: Color, solid: bool = true) -> void:
    var body := StaticBody3D.new() if solid else Node3D.new()
    body.name = label.replace(" ", "_")
    body.position = position
    add_child(body)

    var mesh_instance := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = size
    mesh_instance.mesh = mesh
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    material.roughness = 0.92
    mesh_instance.material_override = material
    body.add_child(mesh_instance)

    if solid:
        var collision := CollisionShape3D.new()
        var shape := BoxShape3D.new()
        shape.size = size
        collision.shape = shape
        body.add_child(collision)

    var sign := Label3D.new()
    sign.text = label
    sign.position = Vector3(0, size.y * 0.5 + 1.2, 0)
    sign.font_size = 32
    sign.outline_size = 8
    body.add_child(sign)

func _add_flat_block(label: String, position: Vector3, size: Vector3, color: Color) -> void:
    var node := MeshInstance3D.new()
    node.name = label.replace(" ", "_")
    node.position = position
    var mesh := BoxMesh.new()
    mesh.size = size
    node.mesh = mesh
    var material := StandardMaterial3D.new()
    material.albedo_color = color
    node.material_override = material
    add_child(node)

func _add_tree(position: Vector3) -> void:
    var trunk := MeshInstance3D.new()
    trunk.position = position + Vector3(0, 1.1, 0)
    var trunk_mesh := CylinderMesh.new()
    trunk_mesh.top_radius = 0.22
    trunk_mesh.bottom_radius = 0.3
    trunk_mesh.height = 2.2
    trunk.mesh = trunk_mesh
    var trunk_material := StandardMaterial3D.new()
    trunk_material.albedo_color = Color(0.30, 0.19, 0.10)
    trunk.material_override = trunk_material
    add_child(trunk)

    var crown := MeshInstance3D.new()
    crown.position = position + Vector3(0, 2.7, 0)
    var crown_mesh := SphereMesh.new()
    crown_mesh.radius = 1.3
    crown_mesh.height = 2.4
    crown.mesh = crown_mesh
    var crown_material := StandardMaterial3D.new()
    crown_material.albedo_color = Color(0.18, 0.42, 0.20)
    crown.material_override = crown_material
    add_child(crown)
