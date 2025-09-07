class_name Level_1 extends Level

@export var player_spawn: Vector2

func _enter_tree() -> void:
	if Global.game_controller.scene.player_spawn_position == Vector2(0,0):
		Global.game_controller.scene.player_spawn_position = player_spawn
