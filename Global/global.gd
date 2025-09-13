extends Node

var verbose: bool = true
var game_controller : GameController
const game_controller_scene = preload("res://Utilities/GameController/game_controller.tscn")

var config = ConfigFile.new()
var err = config.load("res://Data/build_data.cfg")

var commit: String
var build: int
var version = ProjectSettings.get_setting("application/config/version")

func _ready() -> void:
	var game_controller_scene_instance = game_controller_scene.instantiate()
	add_child(game_controller_scene_instance)
	
	var output = []
	OS.execute("CMD.exe", ["/c", "git rev-parse HEAD"], output)
	commit = str(output[0]).replace("\n", "")
	
##	If file doesn't exist, recreate it
	if err != OK:
		print("Build data file not found...", "Creating new build data file")
		config.set_value("Build", "Build", 0)
		config.set_value("Build", "Commit", commit)
		config.save("res://Data/build_data.cfg")
		pass

	build = config.get_value("Build", "Build")
	build = build + 1
	commit = config.get_value("Build", "Commit")
	
	config.set_value("Build", "Commit", commit)
	config.set_value("Build", "Build", build)
	config.save("res://Data/build_data.cfg")

func save_input_map(inputs) -> void:
	config.set_value("Bindings", "Keys", inputs )
	config.save("res://Data/build_data.cfg")
	
