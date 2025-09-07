class_name PlayerStateWalk extends State

@export var player_body: CharacterBody2D
@export var animated_sprite: AnimatedSprite2D 

#enum directions { N, NE, E, SE, S, SW, W, NW }
#var current_direction: directions
var movement_speed = 60

func physics_update(delta) -> void:
	var direction = Input.get_vector("left", "right","up","down")
	var velocity = direction * movement_speed
	
	player_body.velocity = velocity
	player_body.move_and_slide()
	
#	Normalizing the direction and casting it into a vec2i
	var animation_direction = Vector2i(round(direction[0]),round(direction[1]))
	match animation_direction:
		Vector2i(0,-1): #North
			animated_sprite.play("walk_n")
		Vector2i(0,1): #South
			animated_sprite.play("walk_s")
		Vector2i(1,0): #East
			animated_sprite.play("walk_e")
		Vector2i(-1,0): #West
			animated_sprite.play("walk_w")
#			BREAK
		Vector2i(1,-1): #North-East
			animated_sprite.play("walk_ne")
		Vector2i(1,1): #South-East
			animated_sprite.play("walk_se")
		Vector2i(-1,-1): #Nort-West
			animated_sprite.play("walk_nw")
		Vector2i(-1,1): #South-West
			animated_sprite.play("walk_sw")
		_:
			pass
