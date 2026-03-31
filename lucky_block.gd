extends AnimatableBody2D

func _on_hit_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$AnimationPlayer.play("get_hit")
		
