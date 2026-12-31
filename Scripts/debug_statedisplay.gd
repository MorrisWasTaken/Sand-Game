extends Label

# This code updates the label with the current player state
func _process(_delta: float) -> void:
	if globals.PLAYER_STATE == 0: text = "IDLE"
	elif globals.PLAYER_STATE == 1: text = "SAND WALKING"
	elif globals.PLAYER_STATE == 2: text = "WALKING"
	elif globals.PLAYER_STATE == 3: text = "RUNNING"
