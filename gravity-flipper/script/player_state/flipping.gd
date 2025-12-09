extends PlayerState

func _entered() -> void:
	player.anim_sprite.play(&"idle") # Play "idle animation.
	player.velocity = Vector2.ZERO # Reset velocity.
