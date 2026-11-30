extends Node3D

@export var player: XROrigin3D
@export var blur: MeshInstance3D
@export var fade: MeshInstance3D

@export var book: XRToolsPickable
@export var phone: XRToolsPickable
@export var representative: Node3D
@export var hand: XRToolsPickable

func _ready() -> void:
	book.grabbed.connect(blur_vision)
	phone.grabbed.connect(play_voice_message)
	hand.grabbed.connect(transfer_loc)

func blur_vision(pickable, by) -> void:
	if by is XRToolsSnapZone: return
	var mat: Material = blur.get_active_material(0)
	var tween: Tween = create_tween()
	tween.tween_property(mat, "shader_parameter/blur_amount", 5, 1)

func play_voice_message(picked, by) -> void:
	if by is XRToolsSnapZone: return
	await get_tree().create_timer(10).timeout
	representative.start_walking()

func transfer_loc(picked, by) -> void:
	if by is XRToolsSnapZone: return
	var mat: Material = fade.get_active_material(0)
	var tween: Tween = create_tween()
	tween.tween_property(mat, "shader_parameter/alpha", 1, 1)
	tween.tween_interval(1)
	tween.tween_property(mat, "shader_parameter/alpha", 0, 1)
	await get_tree().create_timer(1).timeout
	blur.get_active_material(0).set_shader_parameter("blur_amount", 0)
	player.global_position = Vector3(1.454, 21.86, -16.77)
	hand.process_mode = Node.PROCESS_MODE_DISABLED
	
