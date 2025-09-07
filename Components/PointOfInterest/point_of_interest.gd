extends Area2D

@export var player: Player
@export var track_idx: int

var stream_vol: float = 0
var max_stream_vol: float = 1
var min_stream_vol: float = 0
var max_dist: int = 150
var min_dist: int = 40

func _process(delta: float) -> void:
	var distance_to_player = self.position.distance_to(player.position)
	if distance_to_player > max_dist:
		stream_vol = min_stream_vol
	elif distance_to_player < max_dist:
		stream_vol = remap(distance_to_player, max_dist,min_dist,0,1)
	elif distance_to_player < min_dist:
		stream_vol = max_stream_vol
	
	Global.game_controller.music.set_track_vol(track_idx, stream_vol)
	pass
