extends Path2D

@export var move_speed := 80.0

@onready var _path_follow := %PathFollow2D

var _forward := true

# Move back and forth along the path.
func _physics_process(delta: float) -> void:
	if _forward:
		_path_follow.progress += delta * move_speed
		if is_equal_approx(_path_follow.progress_ratio, 1.0) or _path_follow.progress_ratio > 1.0:
			_forward = false
	else:
		_path_follow.progress -= delta * move_speed
		if is_zero_approx(_path_follow.progress_ratio) or _path_follow.progress_ratio < 0.0:
			_forward = true

	%MoveingPlatform.force_update_transform()
