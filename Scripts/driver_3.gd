extends Node

const DIST = 6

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
const MISSION = preload("uid://c5yoov78345vq")
const SPEECH = preload("uid://00eo48w33th5")
const CRANK = preload("uid://bh447w0m55fd8")
const END = preload("uid://cu25xaq8qblc3")

var look: bool = true
var check_arrival: bool = false

var prog: float = 0

@export var waters: Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rep.visible = false
	well.visible = false
	waypoint.visible = false
	handle1.grabbed.connect(bring_rep)
	handle2.grabbed.connect(bring_rep)
	handle3.grabbed.connect(bring_rep)
	old_handle.grabbed.connect(go_back)
	hand.grabbed.connect(continue_speech)
	area.body_entered.connect(wudu)
	sub.text = "حان وقت الصلاة"
	await get_tree().create_timer(4).timeout
	sub.text = ""
	#new_handle.grabbed.connect(flow_water)

func wudu(body: Node3D) -> void:
	if body.is_in_group("player_body"):
		sub.text = "توضأ اولا"
		await get_tree().create_timer(4).timeout
		sub.text = ""

var count: int = 0

func bring_rep(pickable, by) -> void:
	count += 1
	pickable.grabbed.disconnect(bring_rep)
	pickable.get_parent().get_child(1).emitting = true
	audio.stream = CRANK
	audio.play()
	if count < 3: return
	await audio.finished
	
	#rep.visible = true
	guy_anim.play("talking")
	
	audio.stream = MISSION
	audio.play()
	await audio.finished
	start_walk()

func continue_speech(pickable, by) -> void:
	subtitles.second_speech()
	waypoint.visible = false
	anim.play("idle")
	audio.stream_paused = false
	await get_tree().create_timer(17).timeout
	flow_water()
	audio.stream = END
	audio.play()
	subtitles.third_speech()

func _process(delta: float) -> void:
	follow.progress_ratio = lerp(follow.progress_ratio, prog, 0.1)
	if look:
		guy.look_at(player.global_position, Vector3.ONE, true)
		guy.rotation.x = 0
		guy.rotation.z = 0
	if check_arrival:
		if player.global_position.distance_to(rep.global_position) <= DIST:
			last_talk()
			check_arrival = false

func start_walk() -> void:
	look = false
	var tween: Tween = create_tween()
	tween.tween_property(guy, "rotation_degrees:y", 180, 0.5)
	while true:
		await get_tree().create_timer(0.1).timeout
		if player.global_position.distance_to(guy.global_position) > DIST: 
			guy_anim.play("idle")
			continue
		prog += 0.004
		guy_anim.play("walking")
		if follow.progress_ratio >= 1:
			break
	look = true
	guy_anim.play("idle")

func go_back(pickable, by) -> void:
	pickable.get_parent().find_children("*", "GPUParticles3D")[0].emitting = true
	
	audio.stream = RETURN
	audio.play()
	await audio.finished
	
	look = false
	rep.visible = true
	well.visible = true
	check_arrival = true
	var tween: Tween = create_tween()
	tween.tween_property(guy, "rotation_degrees:y", 0, 0.5)
	
	while true:
		await get_tree().create_timer(0.1).timeout
		if player.global_position.distance_to(guy.global_position) > DIST: 
			guy_anim.play("idle")
			continue
		prog -= 0.003
		guy_anim.play("walking")
		if follow.progress_ratio <= 0:
			break
	look = true
	guy_anim.play("idle")

func last_talk() -> void:
	anim.play("shake")
	waypoint.visible = true
	audio.stream = SPEECH
	audio.play()
	subtitles.first_speech()
	await get_tree().create_timer(2.9).timeout
	audio.stream_paused = true

func flow_water() -> void:
	for w: GPUParticles3D in waters.get_children():
		w.emitting = true
	water.play()

func continue_cutscene() -> void:
	guy_anim.play("idle")
	
