class_name Cave extends Level

@export var player_spawn_position: Vector2

func _ready() -> void:
	Global.game_controller.music.fade_out_track(0)
	Global.game_controller.scene.player_spawn_position = player_spawn_position
	#Global.game_controller.music.fade_in_track(2)
	
