extends CharacterBody3D

var running = false
var sand_walking = false

const TURN_SPEED = 10.0
const SAND_SPEED = 2.0
const WALK_SPEED = 5.0
const RUN_SPEED = 8.0

var SPEED = WALK_SPEED

func _physics_process(delta: float) -> void:
	# Handle Player States
	var current_state := 2

	if Input.is_action_pressed("state_run"):
		SPEED = RUN_SPEED
		current_state = 3
	elif Input.is_action_pressed("state_sand"):
		SPEED = SAND_SPEED
		current_state = 1
	else:
		SPEED = WALK_SPEED
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		$GobotSkin.fall()

	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("walk_left", "walk_right", "walk_up", "walk_down")
	var direction := Vector3(input_dir.x, 0, input_dir.y).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		
		# Get the movement angle
		var target_angle := atan2(direction.x, direction.z)
		# Move towards target angle
		global_rotation.y = lerp_angle(global_rotation.y, target_angle, TURN_SPEED * delta)
		$GobotSkin.move()
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		$GobotSkin.idle()
		current_state = 0
	
	globals.PLAYER_STATE = current_state
	move_and_slide()
