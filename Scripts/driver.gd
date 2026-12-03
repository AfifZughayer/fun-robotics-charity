extends Node3D

@export var player: XROrigin3D
@export var blur: MeshInstance3D
@export var fade: MeshInstance3D

@export var book: XRToolsPickable
@export var phone: XRToolsPickable
@export var representative: Node3D
@export var hand: XRToolsPickable

func _ready() -> void:
	book.grabbed.connect(ring_phone)
	phone.grabbed.connect(play_voice_message)
	hand.grabbed.connect(transfer_loc)
	representative.finished.connect(func(): show_label(Vector3.ZERO, "Shake hands"))
	
	await get_tree().create_timer(20).timeout
	blur_vision()
	show_label(Vector3.ZERO, "Take the book")

func show_label(pos: Vector3, text: String):
	pass

func blur_vision() -> void:
	var mat: Material = blur.get_active_material(0)
	var tween: Tween = create_tween()
	tween.tween_property(mat, "shader_parameter/blur_amount", 5, 1)

func ring_phone() -> void:
	await get_tree().create_timer(5).timeout
	show_label(Vector3.ZERO, "Pick up phone")

func play_voice_message(picked, by) -> void:
	if by is XRToolsSnapZone: return
	await get_tree().create_timer(10).timeout
	representative.start_walking()

func start_fade(interval: float) -> void:
	var mat: Material = fade.get_active_material(0)
	var tween: Tween = create_tween()
	tween.tween_property(mat, "shader_parameter/alpha", 1, 1)
	tween.tween_interval(interval)
	tween.tween_property(mat, "shader_parameter/alpha", 0, 1)

func transfer_loc(picked, by) -> void:
	if by is XRToolsSnapZone: return
	start_fade(1)
	await get_tree().create_timer(1).timeout
	blur.get_active_material(0).set_shader_parameter("blur_amount", 0)
	player.global_position = Vector3(1.454, 21.86, -16.77)
	hand.process_mode = Node.PROCESS_MODE_DISABLED
	
