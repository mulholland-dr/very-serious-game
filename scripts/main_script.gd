extends Node

@export var world_container: Node2D
@export var character: RigidBody2D

var scroll_speed := 0.0
var launch_position := Vector2.ZERO
var max_distance := 0.0
var max_height := 0.0

func _on_launch():
	launch_position = character.position

func _physics_process(delta):
	if character.state == character.State.FLYING:
		world_container.position.x -= scroll_speed * delta

func _calculate_launch(normalised_rpm: float, launch_angle: float) -> Vector2:
	var max_force = 800.0
	var raw_force = normalised_rpm * max_force
	var angle_radians = deg_to_rad(launch_angle)
	var launch_vector = Vector2(cos(angle_radians), -sin(angle_radians)) * raw_force
	return launch_vector
	
func _process(delta):
	if Input.is_action_just_pressed("launch"):
		character.launch(_calculate_launch(1.0, 45.0))
	
