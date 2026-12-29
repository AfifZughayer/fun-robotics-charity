extends Node3D

@onready var parent: CharacterBody3D = get_parent()

var dir: Vector2
var speed = 2

func _process(delta: float) -> void:
	dir = Input.get_vector("left", "right", "up", "down")

func _physics_process(delta: float) -> void:
	parent.velocity = parent.transform.basis * Vector3(dir.x, 0, dir.y) * speed
	parent.move_and_slide()
