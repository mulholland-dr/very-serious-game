extends Node

@export var world_container: Node2D

var scroll_speed := 0.0

func _physics_process(delta):
	#if statement
		world_container.position.x -= scroll_speed * delta
