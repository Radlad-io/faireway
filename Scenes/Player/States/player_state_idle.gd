class_name PlayerStateIdle extends State

@export var player_body: CharacterBody2D
@export var animated_sprite: AnimatedSprite2D

var move_direction : Vector2

func enter() -> void:
	if Global.verbose:
		print("Player: Idle state entered")
	match animated_sprite.animation:
		"walk_n":
			animated_sprite.play("idle_n")
		"walk_ne":
			animated_sprite.play("idle_ne")
		"walk_e":
			animated_sprite.play("idle_e")
		"walk_se":
			animated_sprite.play("idle_se")
		"walk_s":
			animated_sprite.play("idle_s")
		"walk_sw":
			animated_sprite.play("idle_sw")
		"walk_w":
			animated_sprite.play("idle_w")
		"walk_nw":
			animated_sprite.play("idle_nw")
