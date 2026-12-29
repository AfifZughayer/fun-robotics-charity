extends Node3D

@export var player: XROrigin3D
@export var env: WorldEnvironment
@export var fade: MeshInstance3D
@export var subtitles: Label3D
@onready var blur: ColorRect = $"../Blur"

@export var book: XRToolsPickable
@export var phone: XRToolsPickable
@export var representative: Node3D
@export var hand: XRToolsPickable

@export var light: OmniLight3D

@onready var web_fade: ColorRect = $"../WebFade"

@export var audio: AudioStreamPlayer
const NOTIFICATION = preload("uid://cuw83a3ehursj")
const SCRIPT = preload("uid://bmx0sk3f1levo")
const SCRIPT_ENGLISH = preload("uid://cdk2jeaat7642")
const SALAM_ENGLISH = preload("uid://bwd8s70vludr1")
const SALAM = preload("uid://db0g5cud3g8wn")
const SCRIPT_2 = preload("uid://bj3vuthhho8lm")
const SCRIPT_2_ENGLISH = preload("uid://bci7qwbkh0mhb")
const DOCTOR = preload("uid://duf5mx7w5dxgq")
const DOCTOR_ENGLISH = preload("uid://35w7bh8tssi4")

const END = preload("uid://br2xo64ytl6a6")
const END_ENGLISH = preload("uid://bj3vuthhho8lm")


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
	subtitles.text = ""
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
	await get_tree().create_timer(20).timeout #20
	blur_vision()
	book.enabled = true

func _process(delta: float) -> void:
	if not book.is_picked_up():
		book.global_position = book.global_position.lerp(book_init_pos, 0.1)
		book.global_rotation = book.global_rotation.lerp(book_init_rot, 0.1)
	if not phone.is_picked_up():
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
	if RenderingServer.get_current_rendering_method() == "forward_plus": 
		var comp: GaussianBlurCompositorEffect = env.compositor.compositor_effects[0]
		var tween: Tween = create_tween()
		tween.tween_property(comp, "sigma", 15, 1)
		await tween.finished
	else:
		blur.activate_blur()
		await blur.tween.finished
	show_label(book.global_position, "اقرأ الكتاب" if !Global.language else "Read the book")

func ring_phone(picked, by) -> void:
	book.grabbed.disconnect(ring_phone)
	delete_current_label()
	notif = true
	await get_tree().create_timer(5).timeout
	phone.enabled = true
	audio.stream = NOTIFICATION
	show_label(phone.global_position, "افتح الهاتف" if !Global.language else "Open the phone")
	while notif:
		audio.play()
		light.visible = !light.visible
		await get_tree().create_timer(2).timeout

func open_phone(picked, by) -> void:
	delete_current_label()
	light.visible = false
	notif = false
	phone.grabbed.disconnect(open_phone)
	screen.set_surface_override_material(1, APPS)
	button.monitoring = true

func play_voice_message(body) -> void:
	button.queue_free()
	screen.set_surface_override_material(1, VOICE_MAT)
	audio.stream = SCRIPT if !Global.language else SCRIPT_ENGLISH
	audio.play()
	await audio.finished
	screen.set_surface_override_material(1, null)
	await get_tree().create_timer(2).timeout
	audio.stream = knock
	audio.play()
	await audio.finished
	representative.start_walking()
	await representative.finished
	audio.stream = SALAM if !Global.language else SALAM_ENGLISH
	audio.play()
	await get_tree().create_timer(3 if !Global.language else 2.45).timeout
	audio.stop()
	show_label(hand.global_position, "رد السلام" if !Global.language else "Shake his hand")

func start_fade(interval: float) -> void:
	var mat: Material = fade.get_active_material(0)
	var tween: Tween = create_tween()
	tween.tween_property(mat, "shader_parameter/alpha", 1, 1)
	tween.tween_interval(interval)
	tween.tween_property(mat, "shader_parameter/alpha", 0, 1)

func transfer_loc(picked, by) -> void:
	hand.process_mode = Node.PROCESS_MODE_DISABLED
	start_fade(2)
	await get_tree().create_timer(1).timeout
	player.global_position = Vector3(1.454, 21.86, -16.77)
	await get_tree().create_timer(2).timeout
	audio.stream = DOCTOR if !Global.language else DOCTOR_ENGLISH
	audio.play()
	await audio.finished
	audio.stream = SALAM if !Global.language else SALAM_ENGLISH
	audio.play(2.5)
	await get_tree().create_timer(2 if !Global.language else 1.5).timeout
	audio.stream_paused = true
	fix_vision()

func fix_vision() -> void:
	start_fade(4)
	await get_tree().create_timer(1).timeout
	if RenderingServer.get_current_rendering_method() == "forward_plus":
		var comp: GaussianBlurCompositorEffect = env.compositor.compositor_effects[0]
		comp.sigma = 0.01
	else:
		blur.visible = false
	await get_tree().create_timer(4.1).timeout
	audio.stream_paused = false
	await audio.finished
	audio.stream = END if !Global.language else END_ENGLISH
	audio.play()
	#start_subtitles()
	await audio.finished
	web_fade.fade()
	await web_fade.tween.finished
	get_tree().change_scene_to_file("res://Scenes/menu_ui.tscn")

func subtitles_english() -> void:
	label.text = "Many people are still suffering from cataracts"
	await get_tree().create_timer(1).timeout
	label.text = "waiting for someone to help them"
	await get_tree().create_timer(1).timeout
	label.text = "see the beautiful details of life clearly once again"
	await get_tree().create_timer(1).timeout
	label.text = "Extend a helping hand, ease their suffering\nand restore hope to their lives"
	await get_tree().create_timer(1).timeout

func start_subtitles() -> void:
	label.text = "لا يزالُ هناكَ الكثير ممن يعانون من المياه البيضاء"
	await get_tree().create_timer(1).timeout
	label.text = "وينتظرون من يساعدُهم على"
	await get_tree().create_timer(1).timeout
	label.text = "رؤيةِ تفاصيلِ الحياة بوضوحٍ من جديد"
	await get_tree().create_timer(1).timeout
	label.text = "مدّ يد العون، وساهم في تخفيف معاناتهم\nوإعادة الأمل إلى حياتهم"
	await get_tree().create_timer(1).timeout
	
