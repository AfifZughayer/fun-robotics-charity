extends Node3D

@export var player: XROrigin3D
@export var env: WorldEnvironment
@export var fade: MeshInstance3D

@export var book: XRToolsPickable
@export var phone: XRToolsPickable
@export var representative: Node3D
@export var hand: XRToolsPickable

@export var light: OmniLight3D

@export var audio: AudioStreamPlayer
const NOTIFICATION = preload("uid://cuw83a3ehursj")
const SCRIPT = preload("uid://d15fbdtekoxip")
const SCRIPT_2 = preload("uid://bci7qwbkh0mhb")
const DOCTOR = preload("uid://duf5mx7w5dxgq")

const knock = preload("uid://bsn0xs3cmlfe2")


@export var screen: MeshInstance3D
@export var button: Area3D
var og_mat: StandardMaterial3D
const VOICE_MAT = preload("uid://bxum4c2f1cg01")
const APPS = preload("uid://sru2vmwapfwr")

@export var label: PackedScene
var current_label: Node3D

var notif: bool = false
var book_init_pos: Vector3
var book_init_rot: Vector3
var phone_init_pos: Vector3
var phone_init_rot: Vector3

func _ready() -> void:
	button.monitoring = false
	book.enabled = false
	book_init_pos = book.global_position
	book_init_rot = book.global_rotation
	phone.enabled = false
	phone_init_pos = phone.global_position
	phone_init_rot = phone.global_rotation
	book.grabbed.connect(ring_phone)
	phone.grabbed.connect(open_phone)
	hand.grabbed.connect(transfer_loc)
	button.body_entered.connect(play_voice_message)
	await get_tree().create_timer(20).timeout
	blur_vision()
	book.enabled = true

func _process(delta: float) -> void:
	if book.is_picked_up() or phone.is_picked_up(): return
	book.global_position = book.global_position.lerp(book_init_pos, 0.1)
	book.global_rotation = book.global_rotation.lerp(book_init_rot, 0.1)
	phone.global_position = phone.global_position.lerp(phone_init_pos, 0.1)
	phone.global_rotation = phone.global_rotation.lerp(phone_init_rot, 0.1)

func show_label(pos: Vector3, text: String):
	var inst = label.instantiate()
	current_label = inst
	inst.global_position = pos
	inst.get_child(0).text = text
	get_tree().root.add_child(inst)

func delete_current_label() -> void:
	if not current_label: return
	current_label.queue_free()

func blur_vision() -> void:
	var comp: GaussianBlurCompositorEffect = env.compositor.compositor_effects[0]
	var tween: Tween = create_tween()
	tween.tween_property(comp, "sigma", 15, 1)
	await tween.finished
	show_label(book.global_position, "اقرأ الكتاب")

func ring_phone(picked, by) -> void:
	if by is XRToolsSnapZone: return
	book.grabbed.disconnect(ring_phone)
	delete_current_label()
	notif = true
	await get_tree().create_timer(5).timeout
	phone.enabled = true
	audio.stream = NOTIFICATION
	show_label(phone.global_position, "افتح الهاتف")
	while notif:
		audio.play()
		light.visible = !light.visible
		await get_tree().create_timer(2).timeout

func open_phone(picked, by) -> void:
	if by is XRToolsSnapZone: return
	delete_current_label()
	light.visible = false
	notif = false
	phone.grabbed.disconnect(open_phone)
	screen.set_surface_override_material(1, APPS)
	button.monitoring = true

func play_voice_message(body) -> void:
	button.queue_free()
	screen.set_surface_override_material(1, VOICE_MAT)
	audio.stream = SCRIPT
	audio.play()
	await get_tree().create_timer(2.5).timeout
	audio.stream = SCRIPT_2
	audio.play()
	await audio.finished
	audio.stream = SCRIPT
	audio.play(3)
	await audio.finished
	await get_tree().create_timer(2).timeout
	audio.stream = knock
	audio.play()
	await audio.finished
	screen.set_surface_override_material(1, null)
	representative.start_walking()
	await representative.finished
	show_label(hand.global_position, "رد السلام")

func start_fade(interval: float) -> void:
	var mat: Material = fade.get_active_material(0)
	var tween: Tween = create_tween()
	tween.tween_property(mat, "shader_parameter/alpha", 1, 1)
	tween.tween_interval(interval)
	tween.tween_property(mat, "shader_parameter/alpha", 0, 1)

func transfer_loc(picked, by) -> void:
	if by is XRToolsSnapZone: return
	hand.process_mode = Node.PROCESS_MODE_DISABLED
	start_fade(2)
	await get_tree().create_timer(1).timeout
	player.global_position = Vector3(1.454, 21.86, -16.77)
	await get_tree().create_timer(2).timeout
	audio.stream = DOCTOR
	audio.play()
	await audio.finished
	fix_vision()

func fix_vision() -> void:
	start_fade(4)
	await get_tree().create_timer(1).timeout
	var comp: GaussianBlurCompositorEffect = env.compositor.compositor_effects[0]
	comp.sigma = 0.01
