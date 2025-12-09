extends PlayerState


func _entered() -> void:
	player.anim_sprite.play(&"move") # Play "move" animation.


func _tick(delta: float) -> void:
	# Calculate velocy and move.
	var dir := Vector2(Input.get_axis("move_left", "move_right"), 0.0)
	player.velocity = player.velocity.move_toward(dir * player.move_speed, player.acceleration * delta)
	player.move_and_slide()

	if not is_zero_approx(player.velocity.x):
		# Update player horizental orientation.
		player.anim_sprite.flip_h = player.velocity.x < 0.0
