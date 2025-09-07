extends Control

@onready var version_label: Label = $Panel/MarginContainer/CenterContainer/HBoxContainer/VersionLabel
@onready var build_hash_label: Label = $Panel/MarginContainer/CenterContainer/HBoxContainer/HashLabel

signal version_data_receieved(project_version)
signal build_data_receieved(build)
signal commit_data_receieved(commit)

func _ready() -> void:
	version_data_receieved.emit(Global.version)
	build_data_receieved.emit(Global.build)
	commit_data_receieved.emit(Global.commit)
	
func _on_settings_button_pressed() -> void:
	pass
	
func _on_exit_button_pressed() -> void:
	Global.game_controller.exit_game()

func _on_continue_button_pressed() -> void:
	Global.game_controller.scene.change_scene("res://Scenes/Levels/Level01/level01.tscn")
	Global.game_controller.scene.change_gui_scene("res://Components/Menus/PauseMenu/pause_menu.tscn")
	Global.game_controller.music.fade_in_track(1, 2)
	self.queue_free()
