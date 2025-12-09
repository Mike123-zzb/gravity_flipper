extends PlayerState


func _entered() -> void:
	player.anim_sprite.play(&"floating") # Play "floating" animation.
	player.velocity = Vector2.ZERO # Reset player velocity.


func _tick(delta: float) -> void:
	# Apply gravity and move.
	player.velocity += Vector2.DOWN * player.gravity * delta
	player.move_and_slide()
