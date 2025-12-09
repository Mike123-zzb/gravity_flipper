extends Popup

func _ready() -> void:
	hide()


func _process(_delta: float) -> void:
	# When pressed "ESC" or "P", pop up pause menu.
	if Input.is_action_just_pressed("pause"):
		popup_centered()
		get_tree().root.set_input_as_handled()


func _on_resume_btn_pressed() -> void:
	Audio.player_sfx(preload("res://asset/audio/switch2.ogg")) # SFX
	hide()


func _on_retry_btn_pressed() -> void:
	Audio.player_sfx(preload("res://asset/audio/switch2.ogg")) # SFX
	hide()
	get_tree().reload_current_scene() # Restart current level.
	set_input_as_handled()


func _on_exit_btn_pressed() -> void:
	Audio.player_sfx(preload("res://asset/audio/switch2.ogg")) # SFX
	hide()
	get_tree().change_scene_to_file("res://scene/ui/title_screen/title_screen.tscn") # Return to title screen.
	set_input_as_handled()


# Terminate pause statue of scene tree when hiding.
func _on_popup_hide() -> void:
	get_tree().paused = false


# Pause scene tree after popping up.
func _on_about_to_popup() -> void:
	get_tree().paused = true
