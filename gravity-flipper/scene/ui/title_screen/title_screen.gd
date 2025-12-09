extends Control


func _ready() -> void:
	Audio.play_bgm(preload("res://asset/audio/Alpha Dance.ogg")) # BGM


func _on_start_btn_pressed() -> void:
	Audio.player_sfx(preload("res://asset/audio/switch2.ogg")) # SFX
	get_tree().change_scene_to_file("res://scene/level/level.tscn") # Goto level scene.


func _on_quit_btn_pressed() -> void:
	Audio.player_sfx(preload("res://asset/audio/switch2.ogg")) # SFX
	get_tree().quit() # Quit
