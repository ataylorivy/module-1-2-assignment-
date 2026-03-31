extends RigidBody2D
@export var speed: float = 50.0

func _physics_process(delta: float) -> void:
	linear_velocity.x = speed 
	




func _on_wall_tester_body_entered(body: Node2D) -> void:
	speed = -speed
	linear_velocity.y = -50



func _on_player_check_death_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		call_deferred("die")

func die():
	freeze = true
	$AnimationPlayer.play("squish")
	await $AnimationPlayer.animation_finished
	queue_free()
