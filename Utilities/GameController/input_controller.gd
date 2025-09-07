class_name InputController extends Node

@onready var settings_menu: Control = $"../GUI/SettingsMenu"

func toggle_settings_menu() -> void:
	settings_menu.visible = !settings_menu.visible
