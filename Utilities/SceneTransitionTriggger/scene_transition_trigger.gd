class_name SceneTransport extends Area2D

@export var next_scene: String
@export var player_spawn_position: Vector2

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		Global.game_controller.scene.player_spawn_position = player_spawn_position
		Global.game_controller.scene.change_scene(next_scene)
