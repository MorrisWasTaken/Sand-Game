extends Camera3D
@onready var player: CharacterBody3D = $"../Player"

@export var offset: Vector3 = Vector3(0, 2.7, 2.7)
@export var weight: float = 0.07

func _process(_delta: float) -> void:
	#global_position = player.global_position + offset
	global_position = lerp(global_position, player.global_position + offset, weight)
