class_name PlayerStateIdle extends State

@export var player_body: CharacterBody2D
@export var animated_sprite: AnimatedSprite2D

var move_direction : Vector2

func enter() -> void:
	animated_sprite.play("idle_n")
	pass
	
