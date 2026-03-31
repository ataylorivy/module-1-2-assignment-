extends Control

func _on_texture_button_pressed() -> void:
	var start = "res://start_scene.tscn"
	get_tree().call_deferred("change_scene_to_file", start)
