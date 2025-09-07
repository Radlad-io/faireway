class_name SettingMenu extends Control

var config = ConfigFile.new()
var err = config.load("res://Data/settings_data.cfg")

func _ready() -> void:
	if err != OK:
		print("Settings data file not found...", "Creating new build data file")
		config.set_value("Graphics", "Window Mode", _default_window_mode)
		config.save("res://Data/settings_data.cfg")
	
	_loaded_window_mode = config.get_value("Graphics", "Window Mode")
	
	if _default_window_mode != _loaded_window_mode:
		DisplayServer.window_set_mode(_loaded_window_mode)
		window_options_button.select(_loaded_window_mode)
		
	window_options_button.selected = _loaded_window_mode
			
	_save_settings_data()
	_create_action_list()

#region GRAPHICS CONTROL
@onready var window_options_button: OptionButton = $Panel/CenterContainer/VBoxContainer/TabContainer/Graphics/MarginContainer2/VBoxContainer/HSplitContainer/WindowOptionsButton

var _default_window_mode = DisplayServer.WINDOW_MODE_WINDOWED
var _loaded_window_mode

func _on_option_button_item_selected(index: int) -> void:
	match  index:
		0:
			_loaded_window_mode = DisplayServer.WINDOW_MODE_WINDOWED
		1:
			_loaded_window_mode = DisplayServer.WINDOW_MODE_MINIMIZED
		2:
			_loaded_window_mode = DisplayServer.WINDOW_MODE_MAXIMIZED
		3:
			_loaded_window_mode = DisplayServer.WINDOW_MODE_FULLSCREEN
		4:
			_loaded_window_mode = DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
			
	DisplayServer.window_set_mode(_loaded_window_mode)
	
	_save_settings_data()
#endregion

#region AUDIO CONTROL

var audio_master = AudioServer.get_bus_index("Master")
var audio_bus_music = AudioServer.get_bus_index("Music")
var audio_bus_sfx = AudioServer.get_bus_index("SFX")
var audio_bus_ambient = AudioServer.get_bus_index("Abmient")
var audio_bus_ui = AudioServer.get_bus_index("UI")

func _on_master_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(audio_master, linear_to_db(value))


func _on_music_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(audio_bus_music, linear_to_db(value))


func _on_sfx_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(audio_bus_sfx, linear_to_db(value))


func _on_ambient_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(audio_bus_ambient, linear_to_db(value))


func _on_ui_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(audio_bus_ui, linear_to_db(value))
#endregion

#region INPUT CONTROL

@onready var input_mapping_button_scene = preload("res://Components/Menus/SettingsMenu/input_mapping_button.tscn")
@onready var action_list: VBoxContainer = $Panel/CenterContainer/VBoxContainer/TabContainer/Controls/MarginContainer/ScrollContainer/ActionList

var is_remapping = false
var action_to_remap = null
var remapping_button = null

var input_actions = {
	"up": "Move Up",
	"down": "Move Down",
	"left": "Move Left",
	"right": "Move Right",
}

func _create_action_list() -> void:
	
	InputMap.load_from_project_settings()
	for item in action_list.get_children():
		item.queue_free()
		
	for action in input_actions:
		var button = input_mapping_button_scene.instantiate()
		var action_label = button.find_child("LabelAction")
		var input_label = button.find_child("LabelInput")
		
		action_label.text = input_actions[action]
		
		var events = InputMap.action_get_events(action)
		if events.size() > 0:
			input_label.text = events[0].as_text().trim_suffix(" (Physical)")
		else:
			input_label.text = ""
		
		action_list.add_child(button)
		button.pressed.connect(_on_input_mapping_button_pressed.bind(button, action))
		
func _on_input_mapping_button_pressed(button, action):
	if !is_remapping:
		is_remapping = true
		action_to_remap = action
		remapping_button = button
		button.find_child("LabelInput").text = "Press key to bind..."

func _input(event):
	if is_remapping:
		if (event is InputEventKey || (event is InputEventMouseButton && event.pressed)):
			
			if event == InputEventMouseButton && event.double_click:
				event.double_click = false
				
			InputMap.action_erase_events(action_to_remap)
			InputMap.action_add_event(action_to_remap, event)
			_update_action_list(remapping_button, event)
			
			is_remapping = false
			action_to_remap = null
			remapping_button = null
			
			accept_event()


func _update_action_list(button, event):
	button.find_child("LabelInput").text = event.as_text().trim_suffix(" (Physical)")

func _on_reset_inputs_button_pressed() -> void:
	_create_action_list()

#endregion


func _on_back_button_pressed() -> void:
	self.visible = false

func _save_settings_data() -> void:
	config.set_value("Graphics", "Window Mode", _loaded_window_mode)
	config.save("res://Data/settings_data.cfg")

func toggle_settings_menu() -> void:
	self.visible = !self.visible
