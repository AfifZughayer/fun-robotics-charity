extends Node3D

@export var cam: Camera3D

var diff: Vector3

func _ready() -> void:
	diff = cam.global_position - global_position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation.y = cam.rotation.y
	global_position = cam.global_position - diff
