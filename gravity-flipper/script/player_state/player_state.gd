# Base of player state
extends SMState
class_name PlayerState

var player: Player

func _initialized(state_machine: SMBase) -> void:
	# Cache player node for accessing in children classes.
	player = state_machine.owner
