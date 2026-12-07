extends Node

const DIST = 6

@export var handle1: XRToolsPickable
@export var handle2: XRToolsPickable
@export var handle3: XRToolsPickable
@export var handle4: XRToolsPickable
@export var handle5: XRToolsPickable
@export var handle6: XRToolsPickable
@export var hand: XRToolsPickable
@onready var subtitles: Node3D = $"../Subtitles"
@onready var waypoint: Node3D = $"../Path3D/PathFollow3D/rep/Hand/Waypoint"

@export var audio: AudioStreamPlayer
@onready var water: AudioStreamPlayer = $"../water"

@export var player: Node3D
@export var rep: Node3D
@export var follow: PathFollow3D
@export var area: Area3D

@export var anim: AnimationPlayer

@export var sub: Label3D

const SPEECH = preload("uid://00eo48w33th5")
const CRANK = preload("uid://bh447w0m55fd8")
const END = preload("uid://cu25xaq8qblc3")

var look: bool = true

var prog: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rep.visible = false
	handle1.grabbed.connect(bring_rep)
	handle2.grabbed.connect(bring_rep)
	handle3.grabbed.connect(bring_rep)
	handle4.grabbed.connect(flow_water)
	handle5.grabbed.connect(flow_water)
	handle6.grabbed.connect(flow_water)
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
	
	rep.visible = true
	
	audio.stream = SPEECH
	audio.play()
	subtitles.first_speech()
	
	await get_tree().create_timer(2.9).timeout
	audio.stream_paused = true
	#start_walk()

func continue_speech(pickable, by) -> void:
	subtitles.second_speech()
	waypoint.visible = false
	anim.play("idle")
	audio.stream_paused = false
	await audio.finished
	start_walk()


func _process(delta: float) -> void:
	follow.progress_ratio = lerp(follow.progress_ratio, prog, 0.1)
	if look:
		rep.look_at(player.global_position, Vector3.ONE, true)
		rep.rotation.x = 0
		rep.rotation.z = 0

func start_walk() -> void:
	look = false
	var tween: Tween = create_tween()
	tween.tween_property(rep, "rotation_degrees:y", -180, 0.5)
	while true:
		await get_tree().create_timer(0.1).timeout
		if player.global_position.distance_to(rep.global_position) > DIST: 
			anim.play("idle")
			continue
		prog += 0.0015
		anim.play("walking")
		if follow.progress_ratio >= 1:
			break
	continue_cutscene()

func flow_water(pickable, by) -> void:
	var particles = pickable.get_parent().find_children("*", "GPUParticles3D")
	print(particles)
	for p: GPUParticles3D in particles:
		p.emitting = true
	water.play()
	audio.stream = END
	audio.play()
	subtitles.third_speech()

func continue_cutscene() -> void:
	anim.play("idle")
	look = true
