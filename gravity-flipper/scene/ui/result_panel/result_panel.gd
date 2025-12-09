extends Popup


func _ready() -> void:
	hide()
	Global.game_finished.connect(_on_game_finished) # Connect "game_finished" signal from "Global".


# Update display text and popup.
func _on_game_finished(success: bool) -> void:
	if success:
		%Label.text = "CLEAR!"
	else:
		%Label.text = "GAME OVER"
	popup_centered()


func _on_retry_btn_pressed() -> void:
	Audio.player_sfx(preload("res://asset/audio/switch2.ogg")) # SFX
	get_tree().reload_current_scene() # Restart current level.


func _on_exit_btn_pressed() -> void:
	Audio.player_sfx(preload("res://asset/audio/switch2.ogg")) # SFX
	get_tree().change_scene_to_file("res://scene/ui/title_screen/title_screen.tscn") # Return to title screen.
