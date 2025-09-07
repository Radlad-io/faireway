class_name MusicController extends Node

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

var stream: AudioStreamSynchronized

func _ready() -> void:
	stream = audio_stream_player.stream
	
#TODO: Should actually fade out and not just turn on.
# but I can't realy find the volume property
func fade_in_track(idx: int, dur: float = 1.0) -> void:
	stream.set_sync_stream_volume(idx, linear_to_db(1))

func fade_out_track(idx: int, dur: float = 1.0) -> void:
	stream.set_sync_stream_volume(idx, linear_to_db(0))

func set_track_vol(idx: int, vol: float):
	stream.set_sync_stream_volume(idx, linear_to_db(vol))
	
func get_track_count() -> int:
	return stream.stream_count
