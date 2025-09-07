extends Label

func _on_start_menu_commit_data_receieved(commit: Variant) -> void:
	self.text = commit
