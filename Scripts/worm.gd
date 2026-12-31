extends CharacterBody3D

@export var IDLE_RADIUS = 3
@export var SAND_RADIUS = 10
@export var WALK_RADIUS = 40
@export var RUN_RADIUS = 80

@onready var collision: CollisionShape3D = $DetectionArea/Collision

func _physics_process(_delta: float) -> void:
	# The following code changes the Radius of the Collision Area of the DetectionArea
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
	
	move_and_slide()
