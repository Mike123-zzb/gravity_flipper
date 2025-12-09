extends CharacterBody2D
class_name Box

@export var gravity := 980.0


func _ready() -> void:
	# Disable moving behavior during flipping.
	Global.flip_begin.connect(set_process.bind(false))
	Global.flip_end.connect(set_process.bind(true))


func _process(delta: float) -> void:
	if not is_on_floor():
		# Apply velocity if not on floor.
		velocity += Vector2.DOWN * gravity * delta
	else:
		# If is on floor, check the floor is player or not.
		velocity = Vector2.DOWN
		for b in %Area2D.get_overlapping_bodies():
			if b is Player:
				if absf(Vector2.DOWN.angle_to(b.global_position - global_position)) <= PI * 0.25:
					# If the floor is player, add it to collision exception, prevent player characters from getting stuck.
					add_collision_exception_with(b)
				break
	move_and_slide()


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		# If player leaved the additional detection area, remove player from collision exception.
		remove_collision_exception_with(body)
