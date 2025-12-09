@tool
extends Node


var _bgm_player := AudioStreamPlayer.new()


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(_bgm_player)


func play_bgm(stream: AudioStream) -> void:
	if _bgm_player.stream == stream:
		return

	_bgm_player.set_stream(stream)
	_bgm_player.play()


func player_sfx(stream: AudioStream) -> void:
	var sfx := AudioStreamPlayer.new()
	sfx.finished.connect(sfx.queue_free)
	add_child(sfx)
	sfx.stream = stream
	sfx.play()
