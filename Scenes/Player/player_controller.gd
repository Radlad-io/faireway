class_name Player extends CharacterBody2D

@export var camera_zoom: Vector2
@export var player_camera: Camera2D

func _enter_tree() -> void:

	#position = Global.game_controller.scene.player_spawn_position
		
	if player_camera == null:
		print("no camera")
		return
	player_camera.zoom = camera_zoom
	
