extends PlayerState


func _entered() -> void:
	player.anim_sprite.play(&"idle") # Play "idle" animation.


func _tick(delta: float) -> void:
	# Calculate velocity and move.
	var dir := Vector2(Input.get_axis("move_left", "move_right"), 0.0)
	player.velocity = player.velocity.move_toward(dir * player.move_speed, player.acceleration * delta)
	player.move_and_slide()
