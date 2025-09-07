class_name GameController extends Node

@onready var scene: SceneController = $SceneController
@onready var music: MusicController = $MusicController
#@onready var input: InputController = $InputController

# Sets game controller singleton 
func _ready() -> void:
	Global.game_controller = self

func exit_game() -> void:
	get_tree().quit()
