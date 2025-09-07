extends Control

@export var settings_menu: Control

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("escape"):
		visible = !visible

func _on_exit_button_pressed() -> void:
	Global.game_controller.exit_game()

func _on_settings_button_pressed() -> void:
	settings_menu.visible = !settings_menu.visible

func _on_back_button_pressed() -> void:
	print("firing")
	visible = false
