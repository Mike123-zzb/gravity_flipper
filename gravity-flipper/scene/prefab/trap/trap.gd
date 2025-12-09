extends Area2D


func _ready() -> void:
	# Connct "flip_begin" and "flip_end" signal to disable and enable monitoring state.
	Global.flip_begin.connect(func()->void: monitoring = false)
	Global.flip_end.connect(func()->void: monitoring = true)


func _on_body_entered(body: Node2D) -> void:
	# When detecting player.
	if body is Player: 
		body.die() # Let player die.
		Audio.player_sfx(preload("res://asset/audio/lose5.ogg")) # SFX
		Global.game_finish(false) # Notify "Global" that the game is finished, and player is failed.
