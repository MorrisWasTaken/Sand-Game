extends Camera3D
@onready var player: CharacterBody3D = $"../Player"

@export var offset: Vector3 = Vector3(0, 2.7, 2.7)
@export var mult = 1
@export var weight: float = 0.07

func _process(_delta: float) -> void:
	# Handle debug zoom in and zoom out
	if Input.is_action_just_pressed("debug_zoomout+"): # Double the Zoom Multiplier
		mult = mult * 2
	elif Input.is_action_just_pressed("debug_zoomin+"): # Halve the Zoom Multiplier
		mult = mult / 2
	elif Input.is_action_just_pressed("debug_zoomout"): # Zoom out by 1 unit
		mult += 1
	elif Input.is_action_just_pressed("debug_zoomin"): # Zoom in by 1 unit
		mult -= 1
	elif Input.is_action_just_pressed("debug_resetcam"): # Reset the Camera Zoom Multiplier
		mult = 1
	
	
	# Lerp camera to make it smooth
	global_position = lerp(global_position, player.global_position + offset * mult, weight)
