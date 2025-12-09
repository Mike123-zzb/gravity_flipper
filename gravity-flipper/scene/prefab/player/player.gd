extends CharacterBody2D
class_name Player

@export var move_speed := 160.0
@export var acceleration := 300.0 

@export var gravity := 980

var anim_sprite:AnimatedSprite2D:
	get:
		return %AnimatedSprite2D

# Keep sprite's global rotation to 0.
func _process(_delta: float) -> void:
	anim_sprite.global_rotation = 0 #-Global.global_rotation

# Check the game is flipping or not.
func is_flipping() -> bool:
	return Global.flipping

# Enable death state.
func die() -> void:
	stop() # Stop first.
	anim_sprite.hide() # Hide sprite.

# Stop all player behavior.
func stop() -> void:
	anim_sprite.play("idle")
	%FSM.set_physics_process(false)
	%FSM.set_process(false)
