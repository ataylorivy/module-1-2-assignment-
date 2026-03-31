extends Control

func _on_texture_button_pressed() -> void:
	var level = "res://main.tscn"
	get_tree().call_deferred("change_scene_to_file", level)
