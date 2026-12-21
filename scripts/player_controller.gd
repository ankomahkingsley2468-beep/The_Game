extends CharacterBody3D

@export var walk_speed := 4.2
@export var run_speed := 6.2
@export var jump_velocity := 4.65
@export var camera_sensitivity := 0.006
@onready var spring_arm: SpringArm3D = $SpringArm3D

var touch_move := Vector2.ZERO
var run_held := false
var camera_drag_active := false

func _ready() -> void:
    _ensure_input_actions()

func _physics_process(delta: float) -> void:
    var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    if input_vector.length_squared() < 0.001:
        input_vector = touch_move
    var forward := -spring_arm.global_basis.z
    forward.y = 0.0
    forward = forward.normalized()
    var right := spring_arm.global_basis.x
    right.y = 0.0
    right = right.normalized()
    var direction := (right * input_vector.x + forward * input_vector.y).normalized()
    if direction.length_squared() > 0.001:
        var speed := run_speed if run_held or Input.is_action_pressed("run") else walk_speed
        velocity.x = direction.x * speed
        velocity.z = direction.z * speed
        rotation.y = lerp_angle(rotation.y, atan2(-direction.x, -direction.z), delta * 10.0)
    else:
        velocity.x = move_toward(velocity.x, 0.0, walk_speed * delta * 5.0)
        velocity.z = move_toward(velocity.z, 0.0, walk_speed * delta * 5.0)
    if not is_on_floor():
        velocity.y -= float(ProjectSettings.get_setting("physics/3d/default_gravity")) * delta
    elif Input.is_action_just_pressed("jump"):
        velocity.y = jump_velocity
    move_and_slide()

func set_touch_move(value: Vector2) -> void:
    touch_move = value.limit_length(1.0)

func set_run(value: bool) -> void:
    run_held = value

func request_jump() -> void:
    if is_on_floor():
        velocity.y = jump_velocity

func orbit_camera(delta_pixels: Vector2) -> void:
    spring_arm.rotation.y -= delta_pixels.x * camera_sensitivity
    spring_arm.rotation.x = clampf(
        spring_arm.rotation.x - delta_pixels.y * camera_sensitivity,
        deg_to_rad(-55.0),
        deg_to_rad(25.0)
    )

func _ensure_input_actions() -> void:
    var actions := {
        "move_left": KEY_A,
        "move_right": KEY_D,
        "move_forward": KEY_W,
        "move_back": KEY_S,
        "run": KEY_SHIFT,
        "jump": KEY_SPACE
    }
    for action_name in actions:
        if not InputMap.has_action(action_name):
            InputMap.add_action(action_name)
        var event := InputEventKey.new()
        event.physical_keycode = actions[action_name]
        InputMap.action_add_event(action_name, event)
