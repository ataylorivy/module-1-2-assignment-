extends Area2D
signal picked_up
func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		picked_up.emit()
		queue_free()
