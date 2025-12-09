extends StaticBody2D


## Require pick a node in inspector to be controlled by this node.
@export var linked_object: Node2D


var _licked_object_transform: Transform2D
var _licked_object_parent:Node

func _ready() -> void:
	assert(is_instance_valid(linked_object))
	assert(linked_object.is_inside_tree())
	Global.flip_end.connect(func() -> void: _try_recover_button()) # Try to revcover pressed state after fipping.


func _exit_tree() -> void:
	# Queue free linked object if it is necessary.
	if not linked_object.is_queued_for_deletion()\
			and not linked_object.is_inside_tree():
		linked_object.queue_free()


func _try_recover_button() -> void:
	# Linked object is inside tree means that the button is not be pressed.
	if linked_object.is_inside_tree():
		return

	# If any Player or Bos object overlapping, should not recover.
	for b in %Area2D.get_overlapping_bodies():
		if b is Player or b is Box:
			return

	_licked_object_parent.add_child.call_deferred(linked_object) # Add linked object to scene.
	linked_object.set_deferred(&"transform", _licked_object_transform) # Recover its transform.
	%Button.show() # Show the sprite to indicate that button is unpressed
	Audio.player_sfx(preload("res://asset/audio/jump2.ogg")) # SFX


func _on_area_2d_body_exited(body: Node2D) -> void:
	# Avoid change pressed state when flipping.
	if Global.flipping:
		return

	if body is Player or body is Box:
		assert(not linked_object.is_inside_tree())
		_try_recover_button()


func _on_area_2d_body_entered(body: Node2D) -> void:
	# When detecting Player or Box object.
	if body is Player or body is Box:
		# If linked object still inside tree.
		if linked_object.is_inside_tree():
			%Button.hide() # Hide normal state button sprite.
			_licked_object_transform = linked_object.get_transform() # Store object's transform.
			_licked_object_parent = linked_object.get_parent() # Store its parent node.
			_licked_object_parent.remove_child(linked_object) # Remove it from scene tree.
			Audio.player_sfx(preload("res://asset/audio/jump1.ogg")) # SFX
