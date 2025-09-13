class_name PlayerStateWalk extends State

@export var player_body: CharacterBody2D
@export var animated_sprite: AnimatedSprite2D 
@export var movement_speed: int = 40

func enter() -> void:
	if Global.verbose:
		print("Player: Walk state entered")

func physics_update(delta) -> void:
	var direction = Input.get_vector("left", "right","up","down")
	var iso_offset: bool = false
	var velocity
	
#	Normalizing the direction and casting it into a vec2i
	var animation_direction = Vector2i(round(direction[0]),round(direction[1]))
	match animation_direction:
		Vector2i(0,-1): #North
			iso_offset = false
			animated_sprite.play("walk_n")
		Vector2i(0,1): #South
			iso_offset = false
			animated_sprite.play("walk_s")
		Vector2i(1,0): #East
			iso_offset = false
			animated_sprite.play("walk_e")
		Vector2i(-1,0): #West
			iso_offset = false
			animated_sprite.play("walk_w")
		Vector2i(1,-1): #North-East
			iso_offset = true
			animated_sprite.play("walk_ne")
		Vector2i(1,1): #South-East
			iso_offset = true
			animated_sprite.play("walk_se")
		Vector2i(-1,-1): #Nort-West
			iso_offset = true
			animated_sprite.play("walk_nw")
		Vector2i(-1,1): #South-West
			iso_offset = true
			animated_sprite.play("walk_sw")
		_:
			pass
	
	if iso_offset:
		velocity = Vector2(direction.x * 2 , direction.y) * (movement_speed / 1.5)
	else:
		velocity = direction * movement_speed
	
	player_body.velocity = velocity
	player_body.move_and_slide()
