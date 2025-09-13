extends Node

@export var state_machine: Node

#var last_direction
#func _input(event: InputEvent) -> void:
	#var new_direction = Input.get_vector("left","right","up","down")
	#if new_direction == last_direction:
		#return
		#
	#if  new_direction != Vector2(0.0,0.0):
		#state_machine.current_state.transitioned.emit("WalkState")
	#else:
		#state_machine.current_state.transitioned.emit("IdleState")
	#
	#last_direction = new_direction
