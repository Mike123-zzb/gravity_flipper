extends Area2D


func _on_body_entered(body: Node2D) -> void:
	# When detecting player.
	if body is Player:
		body.stop() # Stop player
		Audio.player_sfx(preload("res://asset/audio/upgrade3.ogg")) # SFX
		Global.game_finish(true) # Notify "Global" that the game is finished, and player is successfully clear the game.
