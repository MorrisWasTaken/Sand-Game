extends CharacterBody3D

var running = false
var sand_walking = false

const TURN_SPEED = 10.0
const SAND_SPEED = 2.0
const SPEED = 5.0
const RUN_SPEED = 8.0

func _physics_process(delta: float) -> void:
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
		globals.PLAYER_STATE = 2
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		$GobotSkin.idle()
		globals.PLAYER_STATE = 0
	
	move_and_slide()
