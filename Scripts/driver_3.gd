extends Node

const DIST = 6

@export var handle1: XRToolsPickable
@export var handle2: XRToolsPickable
@export var handle3: XRToolsPickable

@export var new_handle: XRToolsPickable


@export var player: Node3D
@export var rep: Node3D
@export var follow: PathFollow3D

var walk_started: bool = false
var prog: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	handle1.grabbed.connect(bring_rep)
	handle2.grabbed.connect(bring_rep)
	handle3.grabbed.connect(bring_rep)
	new_handle.grabbed.connect(flow_water)
	start_walk()

func bring_rep(pickable, by) -> void:
	if walk_started: return
	rep.visible = true
	start_walk()
	walk_started = true

func _process(delta: float) -> void:
	follow.progress_ratio = lerp(follow.progress_ratio, prog, 0.05)

func start_walk() -> void:
	while true:
		await get_tree().create_timer(0.15).timeout
		if player.global_position.distance_to(rep.global_position) > DIST: continue
		prog += 0.01
		if follow.progress_ratio >= 1:
			break
	continue_cutscene()

func flow_water(pickable, by) -> void:
	pass

func continue_cutscene() -> void:
	pass
