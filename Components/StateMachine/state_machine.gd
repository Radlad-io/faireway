extends Node

@export var initial_state: State

var current_state : State
var next_state: State
var states : Dictionary = {}

func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.transitioned.connect(on_child_transitioned)
	
	if initial_state:
		initial_state.enter()
		current_state = initial_state
		next_state = initial_state

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)

func on_child_transitioned(new_state_name) -> void:
	var state = current_state
	var new_state = states.get(new_state_name.to_lower())
	if !new_state:
		return
	
	if current_state:
		current_state.exit()
	current_state = new_state
	new_state.enter()
	

var last_direction
func _input(event: InputEvent) -> void:
	var new_direction = Input.get_vector("left","right","up","down")
	if new_direction != last_direction:
		next_state = states["walkstate"]
		
	if Input.is_action_just_pressed("engage"):
		next_state = states["shootstate"]
	
	match next_state.name:
		"ShootState":
			current_state.transitioned.emit("ShootState")
		"WalkState":
			current_state.transitioned.emit("WalkState")
		_:
			current_state.transitioned.emit("IdleState")

	#if  new_direction != Vector2(0.0,0.0):
		#current_state.transitioned.emit("WalkState")
	#else:
		#current_state.transitioned.emit("IdleState")
	#
	#last_direction = new_direction
