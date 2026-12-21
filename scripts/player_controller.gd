extends CharacterBody3D

@export var walk_speed := 4.2
@export var run_speed := 6.2
@export var jump_velocity := 4.65
@onready var spring_arm: SpringArm3D = $SpringArm3D

var touch_move := Vector2.ZERO
var run_held := false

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
        var speed := run_speed if run_held else walk_speed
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
