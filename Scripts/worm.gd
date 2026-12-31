extends CharacterBody3D

@export var TURN_SPEED = 1

@export var IDLE_RADIUS = 3
@export var SAND_RADIUS = 10
@export var WALK_RADIUS = 40
@export var RUN_RADIUS = 80

@onready var collision: CollisionShape3D = $DetectionArea/Collision

var sighted: bool = false
var player_pos: Vector3 = Vector3(0,0,0)

@export var roam_range = 200
var roam_pos: Vector3 = Vector3(randi_range(-roam_range, roam_range), -28.0, randi_range(-roam_range,roam_range))

@export var SPEED = 15.0

func _physics_process(delta: float) -> void:
	# The following code changes the Radius of the Collision Area of the DetectionArea
	# in relation to the current player state
	if globals.PLAYER_STATE == 0:
		var shape = SphereShape3D.new()
		shape.radius = IDLE_RADIUS
		collision.shape = shape
	elif globals.PLAYER_STATE == 1:
		var shape = SphereShape3D.new()
		shape.radius = SAND_RADIUS
		collision.shape = shape
	elif globals.PLAYER_STATE == 2:
		var shape = SphereShape3D.new()
		shape.radius = WALK_RADIUS
		collision.shape = shape
	elif  globals.PLAYER_STATE == 3:
		var shape = SphereShape3D.new()
		shape.radius = RUN_RADIUS
		collision.shape = shape
	else:
		push_error("PLAYER_STATE is not valid")
	
	var detect_overlaps = $DetectionArea.get_overlapping_bodies()
	sighted = false
	for body in detect_overlaps:
		if body.name == "Player":
			player_pos = body.global_position
			sighted = true
	
	# If the player is seen move toward him, otherwise move towards roaming point
	# To-Do: Make the worm go to the last seen positon when loosing the player and
	#        make roaming faster
	if sighted:
		var direction = (player_pos - global_position).normalized()
		velocity = direction * SPEED
		# Get the movement angle
		var target_angle := atan2(-direction.x, -direction.z)
		# Move towards target angle
		global_rotation.y = lerp_angle(global_rotation.y, target_angle, TURN_SPEED * delta)
	else:
		var direction = (roam_pos - global_position).normalized()
		velocity = direction * SPEED
		# Get the movement angle
		var target_angle := atan2(-direction.x, -direction.z)
		# Move towards target angle
		global_rotation.y = lerp_angle(global_rotation.y, target_angle, TURN_SPEED * delta)
	
	move_and_slide()


# During the roaming phase get a random position within the range and move towards it
func _on_roam_timer_timeout() -> void:
	roam_pos = Vector3(randi_range(-roam_range, roam_range), -28.0, randi_range(-roam_range,roam_range))
	print(roam_pos)
