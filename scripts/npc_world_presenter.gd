extends Node3D
class_name NpcWorldPresenter

var _actors: Dictionary = {}
var _roster: Array[Dictionary] = []

func _ready() -> void:
    _roster = NpcCatalog.load_roster()
    for index in range(_roster.size()):
        var npc := _roster[index]
        var npc_id := str(npc.get("id", ""))
        if npc_id == "N01":
            continue
        var actor := _make_actor(npc, index)
        add_child(actor)
        _actors[npc_id] = actor
        actor.position = _location_position(str(npc.get("home_or_work", "")), index)

func bind_simulator(simulator: Node) -> void:
    if not simulator.npc_location_changed.is_connected(_on_npc_location_changed):
        simulator.npc_location_changed.connect(_on_npc_location_changed)
    for npc_id in _actors:
        var location: String = str(simulator.get_location(npc_id))
        if not location.is_empty():
            _move_actor(npc_id, location)

func _on_npc_location_changed(npc_id: String, location: String) -> void:
    _move_actor(npc_id, location)

func _move_actor(npc_id: String, location: String) -> void:
    if not _actors.has(npc_id):
        return
    var actor: Node3D = _actors[npc_id]
    var index := int(npc_id.trim_prefix("N")) - 1
    var destination := _location_position(location, index)
    var tween := create_tween()
    tween.tween_property(actor, "position", destination, 2.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

func _location_position(location: String, index: int) -> Vector3:
    var clean := location.to_lower()
    var base := Vector3(-26, 0, 20)
    if clean.contains("welcome") or clean.contains("square"):
        base = Vector3(0, 0, 16)
    elif clean.contains("market") or clean.contains("stall") or clean.contains("storage") or clean.contains("weigh"):
        base = Vector3(18, 0, -18)
    elif clean.contains("school") or clean.contains("class") or clean.contains("library") or clean.contains("canteen") or clean.contains("office") or clean.contains("garden"):
        base = Vector3(-24, 0, -18)
    elif clean.contains("farm") or clean.contains("crop") or clean.contains("irrigation") or clean.contains("river"):
        base = Vector3(-48, 0, -42)
    elif clean.contains("sports") or clean.contains("track") or clean.contains("field"):
        base = Vector3(0, 0, -48)
    elif clean.contains("junction") or clean.contains("depot") or clean.contains("kiosk") or clean.contains("taxi") or clean.contains("bus"):
        base = Vector3(48, 0, -2)
    elif clean.contains("yard") or clean.contains("workshop") or clean.contains("pavilion") or clean.contains("material"):
        base = Vector3(30, 0, 20)
    elif clean.contains("home") or clean.contains("residential"):
        base = Vector3(-48, 0, 36)
    var angle := float(index) * 2.39996
    var radius := 2.0 + float(index % 4) * 0.8
    return base + Vector3(cos(angle) * radius, 0, sin(angle) * radius)

func _make_actor(npc: Dictionary, index: int) -> Node3D:
    var actor := Node3D.new()
    actor.name = str(npc.get("id", "NPC"))
    var body := MeshInstance3D.new()
    body.position = Vector3(0, 0.85, 0)
    var capsule := CapsuleMesh.new()
    capsule.radius = 0.3
    capsule.height = 1.7
    body.mesh = capsule
    var material := StandardMaterial3D.new()
    material.albedo_color = Color.from_hsv(float(index) / 30.0, 0.42, 0.82)
    body.material_override = material
    actor.add_child(body)
    var head := MeshInstance3D.new()
    head.position = Vector3(0, 1.85, 0)
    var sphere := SphereMesh.new()
    sphere.radius = 0.23
    sphere.height = 0.46
    head.mesh = sphere
    var skin := StandardMaterial3D.new()
    skin.albedo_color = Color(0.48, 0.32, 0.23)
    head.material_override = skin
    actor.add_child(head)
    var label := Label3D.new()
    label.text = str(npc.get("name", "Community member")) + "\n" + str(npc.get("occupation", ""))
    label.position = Vector3(0, 2.35, 0)
    label.font_size = 20
    label.outline_size = 5
    actor.add_child(label)
    return actor
