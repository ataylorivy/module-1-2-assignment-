extends Node


func _on_end_body_entered(body: Node2D) -> void:
	var end_scene = "res://end_scene.tscn"
	if body.name == "Player":
		get_tree().call_deferred("change_scene_to_file", end_scene)
