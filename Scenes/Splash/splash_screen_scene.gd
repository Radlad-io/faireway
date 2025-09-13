extends Control

@export var timer: Timer

func _ready() -> void:
#	Quickly bypasses splash screen if dev env
	#if OS.is_debug_build():
		#timer.wait_time = 0.1
	
	timer.connect("timeout", Callable(self, "start"))
	timer.start()



func start() -> void:
	Global.game_controller.scene.change_scene("res://Scenes/Start/start_scene.tscn")
	self.queue_free()
