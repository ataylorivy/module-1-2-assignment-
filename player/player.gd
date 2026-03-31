extends RigidBody2D
@export var health = 5
@export var acceleration : float = 20
var points = 0
@onready var raycast = $RayCast2D
var is_grounded = false

func _physics_process(delta: float) -> void:
	$Label.text = "HP: " + str(health)
	$Label2.text = "points: " + str(points)
	if Input.is_action_pressed("right"):
		$AnimationPlayer.play("run")
		apply_central_impulse(Vector2(acceleration, 0))
	elif Input.is_action_pressed("left"):
		$AnimationPlayer.play("run")
		apply_central_impulse(Vector2(-acceleration, 0))
	elif Input.is_action_just_pressed("jump") and is_grounded:
			$AnimationPlayer.play("jump")
			apply_central_impulse(Vector2(0, -acceleration * 23))
	else:
		$AnimationPlayer.play("idle")


func get_hurt():
	apply_central_impulse(Vector2(-20, -acceleration * 23))
	health -= 1
	if health <= 0:
		die()

func die():
	var start = "res://start_scene.tscn"
	get_tree().call_deferred("change_scene_to_file", start)

func _integrate_forces(state):
	is_grounded = raycast.is_colliding()


func _on_checker_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy") and raycast.is_colliding() == true:
		get_hurt()
func add_point():
	points += 1
