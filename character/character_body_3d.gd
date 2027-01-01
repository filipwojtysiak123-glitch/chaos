extends CharacterBody3D


var speed = 5.0
const JUMP_VELOCITY = 4.5
var loc1 =  3.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_space") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.

	var input_dir := Input.get_vector("ui_a", "ui_d", "ui_w", "ui_s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed * loc1 * delta)
		velocity.z = move_toward(velocity.z, 0, speed * loc1 * delta)

	move_and_slide()
