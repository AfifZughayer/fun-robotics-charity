extends Node

const DIST = 10

@onready var scene_base : XRToolsSceneBase = XRTools.find_xr_ancestor(self, "*", "XRToolsSceneBase")
@onready var white_fade: MeshInstance3D = $"../XROrigin3D/XRCamera3D/WhiteFade"
@onready var web_fade: ColorRect = $"../WebFade"

@export var handle1: XRToolsPickable
@export var handle2: XRToolsPickable
@export var handle3: XRToolsPickable
@export var old_handle: XRToolsPickable
@export var hand: XRToolsPickable
@onready var subtitles: Node3D = $"../Subtitles"
@export var waypoint: Node3D

@export var audio: AudioStreamPlayer
@onready var water: AudioStreamPlayer = $"../water"

@export var player: Node3D
@export var rep: Node3D
@export var guy: Node3D
@export var well: Node3D
@export var follow: PathFollow3D
@export var area: Area3D

@export var anim: AnimationPlayer
@export var guy_anim: AnimationPlayer

@export var sub: Label3D

const RETURN = preload("uid://ba4k2wspvgep6")
const MISSION = preload("uid://cswx7e5wkex40")
const GOING = preload("uid://hw8ypytvhqmo")
const BACK = preload("uid://c2lonpajbq23q")
const SPEECH = preload("uid://twkyhgmj8r3y")
const CRANK = preload("uid://bh447w0m55fd8")
const END = preload("uid://cyjmlelcvpson")
const MISSION_ENGLISH = preload("uid://bitepwunevnxs")
const GOING_ENGLISH = preload("uid://bhv8t0lhj5rjv")
const BACK_ENGLISH = preload("uid://7e8jsbw8vm67")
const SPEECH_ENGLISH = preload("uid://c65gigbifknii")
const RETURN_ENGLISH = preload("uid://cnriwly5iql8a")
const END_ENGLISH = preload("uid://bi7hf6k5prf33")


var look: bool = true
var check_arrival: bool = false

var prog: float = 0

@export var waters: Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rep.visible = false
	
	var meshes = well.find_children("*", "MeshInstance3D")
	for m: MeshInstance3D in meshes:
		for i in m.get_surface_override_material_count():
			var mat: StandardMaterial3D = m.get_active_material(i)
			mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_ALWAYS
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			mat.albedo_color.a = 0
	
	waypoint.visible = false
	handle1.grabbed.connect(bring_rep)
	handle2.grabbed.connect(bring_rep)
	handle3.grabbed.connect(bring_rep)
	old_handle.grabbed.connect(go_back)
	#hand.grabbed.connect(continue_speech)
	area.body_entered.connect(wudu)
	sub.text = "حان وقت الصلاة" if !Global.language else "Time for prayer"
	await get_tree().create_timer(4).timeout
	sub.text = ""
	#new_handle.grabbed.connect(flow_water)

func wudu(body: Node3D) -> void:
	if body.is_in_group("player_body"):
		sub.text = "توضأ اولا" if !Global.language else "Preform ablution first"
		await get_tree().create_timer(4).timeout
		sub.text = ""

var count: int = 0

func bring_rep(pickable, by) -> void:
	count += 1
	pickable.grabbed.disconnect(bring_rep)
	pickable.get_parent().get_child(1).emitting = true
	audio.stream = CRANK
	audio.play(.3)
	if count < 3: return
	await audio.finished
	
	rep.visible = true
	guy_anim.play("idle", 0.4)
	
	audio.stream = MISSION if !Global.language else MISSION_ENGLISH
	audio.play()
	if !Global.language:
		subtitles.first_speech()
	else:
		subtitles.first_speech_english()
	await audio.finished
	start_walk()

func _process(delta: float) -> void:
	follow.progress_ratio = lerp(follow.progress_ratio, prog, 0.1)
	if look:
		guy.look_at(player.global_position, Vector3.ONE, true)
		guy.rotation.x = 0
		guy.rotation.z = 0
		rep.look_at(player.global_position, Vector3.ONE, true)
		rep.rotation.x = 0
		rep.rotation.z = 0
	if check_arrival:
		if player.global_position.distance_to(well.global_position) <= DIST:
			last_talk()
			check_arrival = false

var halfway: bool = false
func start_walk() -> void:
	look = false
	var tween: Tween = create_tween()
	tween.set_parallel()
	tween.tween_property(rep, "rotation_degrees:y", -180, 0.5)
	tween.tween_property(guy, "rotation_degrees:y", 180, 0.5)
	while true:
		await get_tree().create_timer(0.1).timeout
		if player.global_position.distance_to(guy.global_position) > DIST: 
			guy_anim.play("idle", 0.4)
			anim.play("idle", 0.4)
			continue
		prog += 0.004
		guy_anim.play("walking", 0.4)
		anim.play("walking", 0.4)
		if follow.progress_ratio >= 0.5 and not halfway:
			audio.stream = GOING if !Global.language else GOING_ENGLISH
			audio.play()
			if !Global.language:
				subtitles.second_speech()
			else:
				subtitles.second_speech_english()
			halfway = true
		if follow.progress_ratio >= 1:
			break
	look = true
	guy_anim.play("idle", 0.4)
	anim.play("idle", 0.4)
	halfway = false

func go_back(pickable, by) -> void:
	old_handle.grabbed.disconnect(go_back)
	pickable.get_parent().find_children("*", "GPUParticles3D")[0].emitting = true
	
	audio.stream = RETURN if !Global.language else RETURN_ENGLISH
	audio.play()
	if !Global.language:
		subtitles.third_speech()
	else:
		subtitles.third_speech_english()
	await audio.finished
	
	
	look = false
	rep.visible = true
	check_arrival = true
	var tween: Tween = create_tween()
	tween.set_parallel()
	tween.tween_property(guy, "rotation_degrees:y", 0, 0.5)
	tween.tween_property(rep, "rotation_degrees:y", 0, 0.5)
	
	while true:
		await get_tree().create_timer(0.1).timeout
		if player.global_position.distance_to(guy.global_position) > DIST: 
			guy_anim.play("idle", 0.4)
			anim.play("idle", 0.4)
			continue
		prog -= 0.003
		guy_anim.play("walking", 0.4)
		anim.play("walking", 0.4)
		if follow.progress_ratio <= 0.8 and not halfway:
			audio.stream = BACK if !Global.language else BACK_ENGLISH
			audio.play()
			if !Global.language:
				subtitles.forth_speech()
			else:
				subtitles.forth_speech_english()
			halfway = true
		if follow.progress_ratio <= 0:
			break
	look = true
	guy_anim.play("idle", 0.4)
	anim.play("idle", 0.4)

func last_talk() -> void:
	audio.stream = SPEECH if !Global.language else SPEECH_ENGLISH
	audio.play()
	if !Global.language:
		subtitles.fifth_speech()
	else:
		subtitles.fifth_speech_english()
	await get_tree().create_timer(10).timeout
	magic_appear(well)
	await get_tree().create_timer(1).timeout
	flow_water()
	await audio.finished
	audio.stream = END if !Global.language else END_ENGLISH
	audio.play()
	if !Global.language:
		subtitles.sixth_speech()
	else:
		subtitles.sixth_speech_english()
	await audio.finished
	if scene_base:
		scene_base.load_scene("res://Scenes/menu.tscn")
	else:
		web_fade.fade()
		print("test")
		await web_fade.tween.finished
		get_tree().change_scene_to_file("res://Scenes/menu_ui.tscn")

func magic_appear(node):
	node.position.y += 1
	var tween: Tween = create_tween()
	tween.set_parallel()
	var meshes = node.find_children("*", "MeshInstance3D")
	for m: MeshInstance3D in meshes:
		for i in m.get_surface_override_material_count():
			var mat: StandardMaterial3D = m.get_active_material(i)
			tween.tween_property(mat, "albedo_color:a", 1, 1)
	tween.tween_property(node, "position:y", node.position.y-1, 1)

func flow_water() -> void:
	for w: GPUParticles3D in waters.get_children():
		w.emitting = true
	water.play()

func continue_cutscene() -> void:
	guy_anim.play("idle", 0.4)
