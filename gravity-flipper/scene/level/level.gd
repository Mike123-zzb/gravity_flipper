extends Node2D

func _ready() -> void:
	# Reset "Gloabel" state.
	Global.reset()


func _unhandled_input(event: InputEvent) -> void:
	# Avoid flipping continuously.
	if Global.flipping or event.is_echo():
		return

	if event.is_action_pressed("flip_left"):
		Global.flip(-PI * 0.5) # Flip - 90°
		Audio.player_sfx(preload("res://asset/audio/rumble1.ogg")) # SFX
		get_tree().root.set_input_as_handled()
	elif event.is_action_pressed("flip_right"):
		Global.flip(PI * 0.5)  # Flip + 90°
		Audio.player_sfx(preload("res://asset/audio/rumble1.ogg")) # SFX
		get_tree().root.set_input_as_handled()


# Sync rotation with "Gloabl.rotation".
func _process(_delta: float) -> void:
	if is_equal_approx(rotation, Global.global_rotation):
		return
	rotation = Global.global_rotation
