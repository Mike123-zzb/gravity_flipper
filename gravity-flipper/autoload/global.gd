extends Node

signal game_finished(success: bool)
signal flip_begin
signal flip_end

var global_rotation: float = 0.0
var flipping := false

var _tween:Tween

# Reset game state.
func reset() -> void:
	global_rotation = 0.0
	flipping = false
	if _tween:
		if _tween.is_running():
			_tween.stop()
			_tween.kill()
		_tween = null


# Flip.
func flip(rot_rad: float) -> void:
	assert(not flipping)
	_tween = create_tween()
	_tween.tween_callback(flip_begin.emit) # Begin signal
	_tween.tween_callback(func()-> void: flipping = true) # Set flipping flag
	# Tween "global_rotation" to new value in 0.5 sec.
	_tween.tween_property(self, ^"global_rotation", global_rotation + rot_rad, 0.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
	_tween.tween_callback(func()-> void: flipping = false) # Reset flipping flag
	_tween.tween_callback(flip_end.emit) # End signal

# Broadcast game finish event through "game_finished" signal.
func game_finish(success: bool) -> void:
	game_finished.emit(success)
