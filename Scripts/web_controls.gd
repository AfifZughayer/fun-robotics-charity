extends XROrigin3D

const SENS = 0.005

@export var cam: Camera3D

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		cam.rotate_x(-event.relative.y * SENS)
		cam.rotation.x = clamp(cam.rotation.x, -PI/2, PI/2)
		rotate_y(-event.relative.x * SENS)
