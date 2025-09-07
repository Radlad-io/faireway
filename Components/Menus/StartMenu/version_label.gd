extends Label

var _build: int
var _version

func _on_start_menu_version_data_receieved(project_version: Variant) -> void:
	_version = project_version
	self.text = "v" + _version + " b" + str("%06d" % _build) + " - "

func _on_start_menu_build_data_receieved(build: Variant) -> void:
	_build = build
	self.text = "v" + _version + " b" + str("%06d" % _build) + " - "
