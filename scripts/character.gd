extends RigidBody2D

enum State {
	IDLE,
	SPINNING,
	FLYING,
	LANDED
}
var state: State = State.IDLE

var launch_position := Vector2.ZERO
var max_distance := 0.0
var max_height := 0.0

signal landed(distance: float, height: float)

func _ready() -> void:
	freeze = true
	body_entered.connect(_on_body_entered)

func launch(impulse: Vector2) -> void:
	freeze = false
	state = State.FLYING
	launch_position = global_position
	max_distance = 0.0
	max_height = 0.0
	apply_central_impulse(impulse)
	print("Launched")

func _physics_process(delta: float) -> void:
	if state == State.FLYING:
		_fly()

func _fly() -> void:
	var distance = global_position.x - launch_position.x
	var height = launch_position.y - global_position.y

	max_distance = max(max_distance, distance)
	max_height = max(max_height, height)

func _on_body_entered(body):
	if state != State.FLYING:
		return
	if body.is_in_group("ground"):
		print("Landed on ground")
		state = State.LANDED
		freeze = true
		landed.emit(max_distance, max_height)
