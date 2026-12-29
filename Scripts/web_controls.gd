extends XROrigin3D

const SENS = 0.005

@export var cam: Camera3D
@export var ray: RayCast3D
@export var hand: XRToolsSnapZone
@export var cursor: ColorRect

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		cam.rotate_x(-event.relative.y * SENS)
		cam.rotation.x = clamp(cam.rotation.x, -PI/2, PI/2)
		rotate_y(-event.relative.x * SENS)
	
	if not ray: return
	if ray.is_colliding() and event.is_action_pressed("press"):
		var obj: XRToolsPickable = ray.get_collider()
		if hand.has_snapped_object(): 
			hand.drop_object()
			hand.enabled = false
		hand.pick_up_object(obj)
	if event.is_action_pressed("drop") and hand.has_snapped_object():
		hand.drop_object()
		hand.enabled = false

func _process(delta: float) -> void:
	if not ray or not cursor: return
	cursor.color = Color.YELLOW if ray.is_colliding() else Color.WHITE
