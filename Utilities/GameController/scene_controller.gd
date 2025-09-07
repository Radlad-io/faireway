class_name SceneController extends Node

@export var world: Node2D
@export var gui: CanvasLayer

@export var player_spawn_position: Vector2

var current_gui_scene: Control
var start_gui_scene: String = "res://Menus/StartMenu/start_menu.tscn"

func change_gui_scene(new_scene: String = start_gui_scene, delete: bool = true, keep_running: bool = false) -> void:
	if current_gui_scene != null:
		if delete:
			current_gui_scene.queue_free() #removes old scene
		elif keep_running:
			current_gui_scene.visible = false
		else:
			Global.gui.remove_child(current_gui_scene)
	var new = load(new_scene).instantiate()
	gui.add_child(new)
	gui.move_child(new,0)
	current_gui_scene = new

var current_scene: Node2D = null
func change_scene(new_scene: String, delete: bool = true, keep_running: bool = false) -> void:
	if delete && current_scene != null:
		current_scene.queue_free()
	elif keep_running:
		world.visible = false
	else:
		world.remove_child(current_scene)
	var new = load(new_scene).instantiate()
	world.add_child(new)
	world.move_child(new, 0)
	current_scene = new
	

func clear_scenes() -> void:
	for node in world.get_children():
		node.queue_free()
		
func clear_gui() -> void:
	for node in gui.get_children():
		node.queue_free()
